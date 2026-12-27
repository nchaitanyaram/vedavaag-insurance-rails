class EnquiriesController < ApplicationController
  FORM_PAGES = %w[home life health general corporate claims careers contact grievance].freeze

  def create
    target = params[:return_to].to_s
    target = "contact" unless FORM_PAGES.include?(target)
    enquiry = Enquiry.new(enquiry_params)

    if enquiry.valid?
      flash[:enquiry_notice] = "Demo validation successful. No callback request was sent and no enquiry record was saved."
    else
      # Flash contains generic validation feedback only, never submitted personal data.
      flash[:enquiry_error] = "Please provide a valid name, phone number, optional email and interest. The message must be 1,000 characters or fewer."
    end

    redirect_to website_page_path(target, anchor: "quote-form"), status: :see_other
  end

  private

  def enquiry_params
    params.expect(enquiry: [:name, :phone, :email, :interest, :message])
  end
end
