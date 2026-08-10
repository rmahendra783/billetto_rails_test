require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module BillettoRailsTest
  class Application < Rails::Application
    config.paths.add "core/lib", eager_load: true
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    # Enable pure API mode for JSON responses and bypass HTML/CSRF sessions
    config.api_only = true

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    config.autoload_lib(ignore: %w[assets tasks])
  end
end
