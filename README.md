# Billetto Rails Test Application

An event-driven Ruby on Rails API implementing Event-Driven Architecture (EDA) and CQRS using Rails Event Store (RES), Billetto API sync, and Clerk Authentication.

## Architecture & Features

* **Billetto API Sync:** Automatic event ingestion & management.
* **Rails Event Store (RES):** Immutable event store recording domain events (`Voting::EventUpvoted`, `Voting::EventDownvoted`).
* **CQRS Read Model:** Async/Sync projectors aggregating `upvotes_count` and `downvotes_count` in real-time.
* **Clerk Authentication:** (In Progress) Secured voting endpoints using Clerk JWT verification.

## Setup & Installation

```bash
# Install gems
bundle install

# Database setup
rails db:create db:migrate

# Start Server
rails s