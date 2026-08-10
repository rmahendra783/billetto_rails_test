# Billetto Rails Test Application

An event-driven Ruby on Rails API implementing Event-Driven Architecture (EDA) and CQRS using Rails Event Store (RES), Billetto API sync, and Clerk Authentication.

## Architecture & Features

* **Billetto API Sync:** Automatic event ingestion and management via Billetto API service client.
* **Rails Event Store (RES):** Immutable event store recording domain events (`Voting::EventUpvoted`, `Voting::EventDownvoted`) linked to both `Event$id` and `User$id` streams.
* **CQRS Read Model:** Synchronous projector (`Voting::VoteCounterProjector`) updating `upvotes_count` and `downvotes_count` read models in real-time.
* **Clerk Authentication:** Secured `/events/:id/votes` endpoint using Clerk JWT verification with seamless local header fallback (`X-User-Id`).
* **Double Voting Guard:** User stream inspection before publishing events to prevent duplicate votes per event per user.

## Setup & Installation

```bash
# Install gems
bundle install

# Database setup
rails db:create db:migrate

# Start Server
rails s


## If Required Test with Live Environment Setup

Create a `.env` file in the root directory and set API credentials:

```bash
# Clerk JWT Verification Key
CLERK_SECRET_KEY=your_clerk_secret_key

# Billetto API Access Key
BILLETTO_API_KEY=your_billetto_api_key