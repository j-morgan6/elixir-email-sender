# SpikeEmail

Learning project for sending HTML emails in Elixir using Swoosh with a custom Resend adapter.

## What It Does

- Sends professional HTML emails with Swoosh
- Custom-built Resend adapter (built from scratch to learn how adapters work)
- Verified domain sending (`news@joser.ca`)
- Responsive email templates

## Setup

1. **Install dependencies**
   ```bash
   mix deps.get
   ```

2. **Configure API key**
   ```bash
   cp .env.example .env
   # Edit .env and add your Resend API key
   ```

3. **Run**
   ```bash
   export RESEND_API_KEY=your_key_here
   iex -S mix
   ```

## Usage

```elixir
alias SpikeEmail.{Emails, Mailer}

# Send blog announcement
Emails.blog_announcement_email("recipient@example.com")
|> Mailer.deliver()

# Send welcome email
Emails.welcome_email("user@example.com", "John Doe")
|> Mailer.deliver()
```

## How It Works

```
Email Template → Swoosh.Email → Custom Adapter → Finch HTTP → Resend API → Email Sent
```

The custom adapter (`lib/spike_email/adapters/resend.ex`) converts Swoosh emails to Resend's API format.

## Key Files

- `lib/spike_email/adapters/resend.ex` - Custom Swoosh adapter
- `lib/spike_email/emails.ex` - Email templates
- `lib/spike_email/mailer.ex` - Swoosh mailer
- `config/config.exs` - Configuration

## Built With

- Swoosh - Email composition
- Finch - HTTP client
- Resend - Email delivery API
