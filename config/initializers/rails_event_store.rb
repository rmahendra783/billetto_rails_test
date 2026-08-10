# config/initializers/rails_event_store.rb
require "rails_event_store"
require "aggregate_root"
require "arkency/command_bus"

Rails.configuration.to_prepare do
  # Use RailsEventStore::Client instead of RubyEventStore::Client
  Rails.configuration.event_store = RailsEventStore::Client.new
  Rails.configuration.command_bus = Arkency::CommandBus.new

  # Register subscriptions/handlers here if needed
end