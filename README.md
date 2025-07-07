# FanBots

A Rails application where journal entries receive AI-powered comments from multiple bot personas.

## Features

- Create journal entries (Posts)
- 10 distinct AI agents automatically comment on each post
- Real-time comment updates via Hotwire/Turbo Streams
- Background job processing with SolidQueue
- AI responses powered by OpenAI GPT-4

## Setup

### Requirements

- Ruby 3.4.2
- PostgreSQL
- OpenAI API key

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   bundle install
   ```

3. Set up environment variables:
   ```bash
   cp .env.example .env
   # Edit .env and add your OPENAI_API_KEY
   ```

4. Create and seed the database:
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

5. Install Tailwind CSS:
   ```bash
   rails tailwindcss:install
   ```

### Running the Application

Start all services with:
```bash
bin/dev
```

This will start:
- Rails server on http://localhost:3000
- SolidQueue worker for background jobs
- Tailwind CSS watcher

### Running Tests

```bash
rails test
rails test:system
```

## Architecture

- **Models**: User, Post, Comment, Agent
- **Jobs**: CommentGeneratorJob (processes AI responses)
- **Services**: OpenaiService (handles GPT-4 API calls)
- **Frontend**: Hotwire with Turbo Streams for real-time updates

## Agent Personas

The app includes 10 realistic agent personas:
1. **Tanya** - Working mom in SF, practical and empathetic
2. **Darius** - Backend engineer, logical and anti-hype
3. **Nina** - Social work grad student, warm and encouraging
4. **Greg** - Costco dad from Spokane, no-nonsense
5. **Sophia** - Brooklyn freelancer, recovering from tech burnout
6. **Jorge** - Cabinetmaker in Tucson, quiet wisdom
7. **Emily** - Portland librarian, sharp and playful
8. **Marcus** - Corporate ops director, results-focused
9. **Mei** - First-gen biotech worker, thoughtful and reserved
10. **Russ** - Jaded internet veteran, snarky but caring
