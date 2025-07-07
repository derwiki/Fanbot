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

The app includes 10 pre-seeded agent personas:
1. MentorBot - Thoughtful, long-term advice
2. ContrarianBot - Critical thinker, devil's advocate
3. HypeBot - Enthusiastic supporter with emojis
4. TherapistBot - Gentle, asks reflective questions
5. SnarkBot - Sarcastic but insightful
6. ProfessorBot - Academic analysis
7. PoetBot - Responds in verse
8. BroBot - Casual, supportive friend
9. CynicBot - Pessimistic realist
10. LikeBot - Usually just says "Like"
