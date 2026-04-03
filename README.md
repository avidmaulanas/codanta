# Codanta

Codanta is a Rails 8 snippet manager for saving, organizing, previewing, and reusing code snippets.

## Stack

- Ruby 3.4.8
- Rails 8.1
- SQLite
- Tailwind CSS 4
- HAML
- Kamal for container deployment

## Local setup

1. Install Ruby `3.4.8`.
2. Install dependencies:

```bash
bundle install
```

3. Set up the database:

```bash
bin/rails db:prepare
```

4. Start the app:

```bash
bin/dev
```

## Deploy with Kamal on a Local VPS

Codanta is configured for a single-server Kamal deployment on Ubuntu `24.04 x86_64`.

Full step-by-step deployment guide:

- [docs/KAMAL_DEPLOYMENT.md](docs/KAMAL_DEPLOYMENT.md)

Quick start:

```bash
export KAMAL_REGISTRY_USERNAME=avidmaulanas
export KAMAL_REGISTRY_PASSWORD=your-github-token
bundle install
bundle exec kamal setup
bundle exec kamal deploy
```

Useful commands:

```bash
bundle exec kamal details
bundle exec kamal logs
bundle exec kamal shell
bundle exec kamal console
```

## Command summary

### First deploy

```bash
export KAMAL_REGISTRY_USERNAME=avidmaulanas
export KAMAL_REGISTRY_PASSWORD=your-github-token
bundle install
bundle exec kamal setup
bundle exec kamal deploy
```

### Later deploys

```bash
export KAMAL_REGISTRY_USERNAME=avidmaulanas
export KAMAL_REGISTRY_PASSWORD=your-github-token
bundle exec kamal deploy
```

### Daily operations

```bash
bundle exec kamal console
bundle exec kamal shell
bundle exec kamal logs
bundle exec kamal details
```

### SQLite note

This app stores SQLite files in `/rails/storage`, and Kamal mounts that path as the persistent Docker volume `codanta_storage`. That is acceptable for a single-server personal project.

Do not keep this SQLite layout if you later move to multi-server deployment.

## Deployment files

- [`config/deploy.yml`](/config/deploy.yml): Kamal server, proxy, registry, env, and volume settings
- [`.kamal/secrets`](/.kamal/secrets): local secret resolution for Kamal
- [`Dockerfile`](/Dockerfile): production image build
- [`config/environments/production.rb`](/config/environments/production.rb): host and SSL behavior driven by deploy env vars
