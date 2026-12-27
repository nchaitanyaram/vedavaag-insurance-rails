Rails.application.routes.draw do
  root "pages#show", defaults: { page: "home" }

  get "about", to: "pages#show", defaults: { page: "about" }, as: :about
  get "insurance/life", to: "pages#show", defaults: { page: "life" }, as: :life_insurance
  get "insurance/health", to: "pages#show", defaults: { page: "health" }, as: :health_insurance
  get "insurance/general", to: "pages#show", defaults: { page: "general" }, as: :general_insurance
  get "insurance/corporate", to: "pages#show", defaults: { page: "corporate" }, as: :corporate_insurance
  get "services", to: "pages#show", defaults: { page: "services" }, as: :services
  get "claims", to: "pages#show", defaults: { page: "claims" }, as: :claims
  get "partners", to: "pages#show", defaults: { page: "partners" }, as: :partners
  get "resources", to: "pages#show", defaults: { page: "resources" }, as: :resources
  get "compliance", to: "pages#show", defaults: { page: "compliance" }, as: :compliance
  get "careers", to: "pages#show", defaults: { page: "careers" }, as: :careers
  get "contact", to: "pages#show", defaults: { page: "contact" }, as: :contact
  get "grievance", to: "pages#show", defaults: { page: "grievance" }, as: :grievance
  get "privacy", to: "pages#show", defaults: { page: "privacy" }, as: :privacy
  get "terms", to: "pages#show", defaults: { page: "terms" }, as: :terms
  get "template", to: "pages#show", defaults: { page: "template" }, as: :template

  # Validation-only demonstration. No enquiry data is persisted.
  post "enquiries", to: "enquiries#create", as: :enquiries

  get "up", to: "rails/health#show", as: :rails_health_check
end
