require "test_helper"

class EnquiryTest < ActiveSupport::TestCase
  def valid_attributes
    { name: "Example", phone: "+91 9876543210", email: "demo@example.com", interest: "General enquiry", message: "Testing" }
  end

  test "accepts a valid enquiry without database persistence" do
    enquiry = Enquiry.new(valid_attributes)
    assert enquiry.valid?
    assert_not enquiry.respond_to?(:save)
  end

  test "email is optional" do
    assert Enquiry.new(valid_attributes.merge(email: "")).valid?
  end

  test "rejects invalid required fields and interest" do
    enquiry = Enquiry.new(name: "", phone: "ABC", email: "invalid", interest: "Not offered")
    assert_not enquiry.valid?
    assert enquiry.errors[:name].any?
    assert enquiry.errors[:phone].any?
    assert enquiry.errors[:email].any?
    assert enquiry.errors[:interest].any?
  end

  test "rejects too few phone digits even with spaces" do
    enquiry = Enquiry.new(valid_attributes.merge(phone: "+1     2"))
    assert_not enquiry.valid?
    assert enquiry.errors[:phone].any?
  end

  test "rejects overly long messages" do
    assert_not Enquiry.new(valid_attributes.merge(message: "x" * 1001)).valid?
  end
end
