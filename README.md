# Billetto Events Test

A Rails application that fetches events from the Billetto API, displays them, and allows authenticated users to vote on events using Rails Event Store.

## Tech Stack

- Ruby on Rails 8.1.3
- Ruby 4.0.2
- PostgreSQL
- Rails Event Store — voting feature using event-driven architecture
- Clerk — user authentication
- Bootstrap 5 — UI

## Setup

### 1. Clone the repo

```bash
git clone <your-repo-url>
cd billetto_events
```

### 2. Install dependencies

```bash
bundle install
```

### 3. Environment variables

Create a `.env` file in the root:

```bash
# Billetto API
BILLETTO_API_KEY=your_billetto_api_key_here

# Clerk Authentication
CLERK_SECRET_KEY=sk_test_your_key_here
CLERK_PUBLISHABLE_KEY=pk_test_your_key_here
CLERK_SIGN_IN_URL=/sign-in
CLERK_SIGN_UP_URL=/sign-up
```

**Getting Billetto API key:**
- Create an account at billetto.dk
- Go to your profile → Developer settings
- Generate an API key pair

**Getting Clerk keys:**
- Create an account at clerk.com
- Create a new application
- Go to API Keys section and copy both keys

### 4. Setup database

```bash
bundle exec rails db:create
bundle exec rails db:migrate
```

### 5. Import events from Billetto

```bash
bundle exec rails console
```

```ruby
result = BillettoApiService.new.call
puts "Imported #{result} events"

# Check what was imported
Event.count
Event.first
Event.published.upcoming.count
```

### 6. Start the server

```bash
bundle exec rails server
```

Visit `http://localhost:3000`

## Running Tests

```bash
# All specs
bundle exec rspec

# Individual
bundle exec rspec spec/models/event_spec.rb
bundle exec rspec spec/services/billetto_api_service_spec.rb
bundle exec rspec spec/controllers/votes_controller_spec.rb
bundle exec rspec spec/controllers/events_controller_spec.rb
```
