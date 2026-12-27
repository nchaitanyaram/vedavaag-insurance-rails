class PagesController < ApplicationController
  PAGE_TITLES = {
    "home" => "Vedavaag",
    "about" => "About Us",
    "life" => "Life Insurance",
    "health" => "Health Insurance",
    "general" => "General Insurance",
    "corporate" => "Corporate & Employee Benefits",
    "services" => "Our Services",
    "claims" => "Claims Support",
    "partners" => "Insurer Partners",
    "resources" => "Resources & Calculators",
    "compliance" => "Compliance & Disclosures",
    "careers" => "Careers",
    "contact" => "Get a Quote / Contact Us",
    "grievance" => "Grievance Redressal",
    "privacy" => "Privacy Policy",
    "terms" => "Terms of Use",
    "template" => "Website Launch Checklist"
  }.freeze

  def show
    # Read the route default, not a user-supplied query parameter.
    @page = request.path_parameters[:page].to_s
    raise ActionController::RoutingError, "Page not found" unless PAGE_TITLES.key?(@page)

    @page_title = PAGE_TITLES.fetch(@page)
    render template: "pages/#{@page}"
  end
end
