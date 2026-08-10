# config/initializers/rails_event_store.rb
require "rails_event_store"
require "aggregate_root"
require "arkency/command_bus"

Rails.configuration.to_prepare do
  event_store = RailsEventStore::Client.new
  Rails.configuration.event_store = event_store
  Rails.configuration.command_bus = Arkency::CommandBus.new

  # Require events and projector explicitly to ensure autoloading
  require_relative "../../app/domain/voting/events"
  require_relative "../../app/domain/voting/vote_counter_projector"

  # Register projector to subscribe to Voting events
  projector = Voting::VoteCounterProjector.new
  event_store.subscribe(projector, to: [Voting::EventUpvoted, Voting::EventDownvoted])
end