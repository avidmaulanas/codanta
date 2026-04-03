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

This project is configured for a single-server Kamal deployment on a local VPS using Ubuntu `24.04 x86_64`.

Default target:

- Hostname: `your-app-host.example`
- IPv4: `103.253.212.181`
- SSH user: `ubuntu`

### Deployment flow

The deploy is run from your local machine. Kamal will:

- build the production image for `amd64`
- push the image to `ghcr.io`
- connect to the VPS over SSH as `ubuntu`
- run the app behind Kamal Proxy with HTTPS enabled when the configured host is reachable
- mount persistent SQLite storage at `/rails/storage`

### 1. Confirm the server prerequisites

Make sure the configured hostname resolves to `103.253.212.181` in the environment where the app will be accessed.

Before the first deploy, the VPS must already have:

- Docker installed and working
- SSH access for the `ubuntu` user
- inbound ports `22`, `80`, and `443` open
- hostname resolution for your configured app host to `103.253.212.181`

This README assumes that base server setup is already done.

If your configured host is only an internal or private hostname, keep using it only if clients can resolve it. If you want public HTTPS access, use a publicly resolvable host value in [`config/deploy.yml`](/config/deploy.yml).

### 2. Confirm deploy configuration

The main deployment settings are already configured in [`config/deploy.yml`](/config/deploy.yml):

- image: `ghcr.io/avidmaulanas/codanta`
- server: `103.253.212.181`
- SSH user: `ubuntu`
- configured host: `your-app-host.example`
- SSL: enabled
- persistent volume: `codanta_storage:/rails/storage`

Change that file if your server IP, hostname, registry, or image name differs.

### 3. Export registry credentials locally

This project pushes images to `ghcr.io`. Create a GitHub personal access token with package write access, then export these variables on your local machine:

```bash
export KAMAL_REGISTRY_USERNAME=avidmaulanas
export KAMAL_REGISTRY_PASSWORD=your-github-token
```

If you use a different GitHub account or organization, update both the exported username and the image name in [`config/deploy.yml`](/config/deploy.yml).

### 4. Confirm secrets resolution

The project includes a local Kamal secrets file at [`.kamal/secrets`](/.kamal/secrets). It resolves:

- `KAMAL_REGISTRY_PASSWORD` from your local shell
- `RAILS_MASTER_KEY` from [`config/master.key`](/config/master.key)

Do not commit real secrets.

### 5. Run the first deploy

Run these commands on your local machine:

```bash
bundle install
bundle exec kamal setup
bundle exec kamal deploy
```

Use `bundle exec kamal setup` only for the first deployment or when Kamal infrastructure on the server needs to be recreated. For normal updates, `bundle exec kamal deploy` is enough.

### 6. Verify the deployed app

After deploy completes, verify:

- `https://your-app-host.example` loads successfully
- `https://your-app-host.example/up` returns the Rails health check
- app data persists across container restarts because SQLite is stored in the Docker volume `codanta_storage`

### 7. Useful commands

Run these commands on your local machine:

```bash
bundle exec kamal console
bundle exec kamal shell
bundle exec kamal logs
bundle exec kamal details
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
