# Billetto Rails Test Application

An event-driven Ruby on Rails API implementing Event-Driven Architecture (EDA) and CQRS using Rails Event Store (RES), Billetto API sync, and Clerk Authentication.

## Architecture & Features

* **Billetto API Sync (Anti-Corruption Layer):** Idempotent public event ingestion via `Billetto::SyncEvents` service with individual event exception isolation to log and skip malformed payloads without aborting batch processing.
* **Rails Event Store (RES) Stream Dual-Linking:** Domain events (`Voting::EventUpvoted`, `Voting::EventDownvoted`) are published to primary `Event$id` streams and linked to `User$id` streams for complete auditability.
* **CQRS Read Model Projection:** Synchronous projector (`Voting::VoteCounterProjector`) updating `upvotes_count` and `downvotes_count` aggregate read models on the `events` table in real-time.
* **Clerk Authentication Middleware:** Secured API endpoints via server-side Clerk JWT token verification (`Authenticatable` concern) with header fallback (`X-User-Id`).
* **Double-Voting Prevention Guard:** Domain commands inspect the user's RES stream (`User$user_id`) prior to publishing events to enforce single-vote constraints per event per user.

## Setup & Installation

```bash
# 1. Install dependencies
bundle install

# 2. Database setup
rails db:create db:migrate

# 3. Manually trigger Billetto Sync (Optional)
rails runner "Billetto::SyncEvents.call"

# 4. Start Rails Server
rails s


Environment Setup & Resilience Fallback Disclosure

Create a `.env` file in the root directory:
Create a `.env` file in the root directory and set API credentials:

```bash
# Clerk JWT Verification Key
CLERK_SECRET_KEY=your_clerk_secret_key

# Billetto API Access Key
BILLETTO_API_KEY=your_billetto_api_key

