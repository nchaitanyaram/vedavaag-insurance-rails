require_relative "boot"
require "rails"
# Database-free Rails: load only the frameworks needed by this website.
require "active_model/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module VedavaagInsurance
  class Application < Rails::Application
    config.load_defaults 8.1
    config.autoload_lib(ignore: %w[assets tasks])
    config.time_zone = "Asia/Kolkata"
    config.i18n.default_locale = :en
    # No Active Record, Active Storage, mailer, jobs or database-backed services.
    config.session_store :cookie_store, key: "_vedavaag_insurance_session", same_site: :lax
  end
end
