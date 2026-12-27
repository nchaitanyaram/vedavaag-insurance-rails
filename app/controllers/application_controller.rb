class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  PAGE_ROUTES = {
    "home" => :root_path,
    "about" => :about_path,
    "life" => :life_insurance_path,
    "health" => :health_insurance_path,
    "general" => :general_insurance_path,
    "corporate" => :corporate_insurance_path,
    "services" => :services_path,
    "claims" => :claims_path,
    "partners" => :partners_path,
    "resources" => :resources_path,
    "compliance" => :compliance_path,
    "careers" => :careers_path,
    "contact" => :contact_path,
    "grievance" => :grievance_path,
    "privacy" => :privacy_path,
    "terms" => :terms_path,
    "template" => :template_path
  }.freeze

  private

  def website_page_path(page, **options)
    helper = PAGE_ROUTES.fetch(page.to_s, :contact_path)
    public_send(helper, **options)
  end
end
