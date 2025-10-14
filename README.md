# Rails SaaS Starter Kit

A production-ready Rails 8 + Inertia + Svelte 5 starter kit for building SaaS products.

## Features

- 🔐 Passwordless authentication (magic links + OAuth)
- 👥 Account-based multi-tenancy
- 💳 Polar.sh payment integration
- 📧 Transactional emails via Resend
- 🎨 Svelte 5 + Tailwind CSS + bits-ui
- 🔧 Admin panel with metrics
- ✅ 100% test coverage with Minitest
- 🚀 Kamal 2 deployment ready

## Quick Start

```bash
# Clone and setup
git clone <your-repo>
cd rails-saas-starter
bin/setup

# Start development server
bin/dev

# Run tests
rails test
```

See [docs/SETUP.md](docs/SETUP.md) for detailed instructions.

## Documentation

- [Setup Guide](docs/SETUP.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Customization](docs/CUSTOMIZATION.md)
- [Polar Setup](docs/POLAR_SETUP.md)
- [Email Notifications](docs/EMAIL_NOTIFICATIONS.md)
- [Admin Panel](docs/ADMIN_PANEL.md)
- [Testing](docs/TESTING.md)
- [Deployment](docs/DEPLOYMENT.md)

## Tech Stack

- Rails 8.0.3
- PostgreSQL 18
- Inertia.js + Svelte 5
- Tailwind CSS + bits-ui
- Solid Queue
- Resend
- Polar.sh

## License

MIT
