require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  ROUTES = {
    "/" => "Protecting What Matters.",
    "/about" => "About Us",
    "/insurance/life" => "Life insurance",
    "/insurance/health" => "Health insurance",
    "/insurance/general" => "General insurance",
    "/insurance/corporate" => "Corporate & employee benefits",
    "/services" => "Our services",
    "/claims" => "Claims support",
    "/partners" => "Insurer partners",
    "/resources" => "Resources & calculators",
    "/compliance" => "Compliance & disclosures",
    "/careers" => "Careers & advisor enquiries",
    "/contact" => "Get a quote / Contact us",
    "/grievance" => "Grievance redressal",
    "/privacy" => "Privacy policy",
    "/terms" => "Terms of use",
    "/template" => "Website launch checklist"
  }.freeze

  test "application does not require Active Record or a database configuration" do
    assert_not defined?(ActiveRecord::Base), "Active Record must not be loaded"
    assert_not Rails.root.join("config/database.yml").exist?
    assert_not Rails.root.join("db").exist?
  end

  test "all 17 public routes render with shared navigation and page headings" do
    ROUTES.each do |path, expected|
      get path
      assert_response :success, path
      assert_select "#navigation", count: 1
      assert_select "main h1", count: 1 do |headings|
        assert_includes headings.first.text, expected
      end
      assert_select "footer", count: 1
    end
  end

  test "homepage includes its photographs and Rails quote form" do
    get root_path
    assert_response :success
    assert_select "img.hero-photo[src*='hero']", count: 1
    assert_select "img.section-photo[src*='advisors']", count: 1
    assert_select "img.section-photo[src*='community']", count: 1
    assert_select "form.enquiry-form[action=?][method='post']", enquiries_path, count: 1
    assert_select "input[name='enquiry[name]'][required]", count: 1
    assert_select "select[name='enquiry[interest]']", count: 1
  end

  test "query parameters cannot choose an alternate view" do
    get about_path, params: { page: "privacy" }
    assert_response :success
    assert_select "main h1", text: "About Us"
  end

  test "valid demo enquiry returns to the submitting page with no personal data displayed" do
    post enquiries_path, params: {
      return_to: "home",
      enquiry: {
        name: "Example User", phone: "+91 9876543210",
        email: "demo@example.com", interest: "Life insurance", message: "Demo only"
      }
    }
    assert_response :see_other
    assert_redirected_to root_path(anchor: "quote-form")
    follow_redirect!
    assert_response :success
    assert_select ".form-status", text: /Demo validation successful/
    assert_no_match(/demo@example\.com/, response.body)
  end

  test "invalid demo enquiry returns accessible error feedback" do
    post enquiries_path, params: {
      return_to: "contact",
      enquiry: { name: "", phone: "abc", interest: "Unknown" }
    }
    assert_response :see_other
    assert_redirected_to contact_path(anchor: "quote-form")
    follow_redirect!
    assert_select ".form-status.form-error[role='alert']"
  end

  test "return_to cannot redirect to an external website" do
    post enquiries_path, params: {
      return_to: "https://example.com",
      enquiry: { name: "Example", phone: "9876543210", interest: "General enquiry" }
    }
    assert_redirected_to contact_path(anchor: "quote-form")
  end
end
