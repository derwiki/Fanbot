# FanBots Implementation Plan

## Setup and Configuration
- [x] Fix database configuration (switch from SQLite to PostgreSQL)
- [x] Add required gems (ruby-openai, dotenv-rails)
- [x] Configure SolidQueue
- [x] Set up database schema for SolidQueue

## Models
- [x] Generate User model
- [x] Generate Agent model
- [x] Generate Post model
- [x] Generate Comment model
- [x] Add model associations
- [x] Add model validations

## Database Setup
- [x] Create and run migrations
- [x] Create seed data for 10 agents
- [x] Create seed data for test user

## Controllers
- [x] Generate Posts controller
- [x] Set up ApplicationController with current_user stub
- [x] Implement Posts#index
- [x] Implement Posts#show
- [x] Implement Posts#new and #create

## Jobs
- [x] Generate CommentGeneratorJob
- [x] Implement job to call OpenAI for each agent

## Services
- [x] Create OpenAI service object
- [x] Implement prompt construction logic
- [x] Handle API responses and error cases

## Views
- [x] Create Posts index view
- [x] Create Posts show view with Turbo Streams
- [x] Create Posts form
- [x] Create Comment partial
- [x] Set up Turbo Stream broadcasts

## Hotwire Integration
- [x] Configure Turbo Streams for comments
- [x] Add stimulus controller for form handling (if needed)
- [x] Test real-time comment updates

## Testing
- [x] Write model tests (basic validations)
- [x] Write job tests (covered by system test)
- [x] Write service tests (stubbed for testing)
- [x] Write system test for end-to-end flow

## Final Steps
- [x] Test full flow manually
- [x] Add error handling
- [x] Clean up and refactor
- [x] Add README documentation
- [x] Configure Procfile for all services