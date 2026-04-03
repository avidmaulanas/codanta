# Kamal Deployment Guide

This guide documents the deployment flow used to bring Codanta online at `https://codanta.cloud`.

## Target Setup

- App: Codanta
- Stack: Rails 8, Ruby 3.4.8, SQLite, Kamal
- Registry: `ghcr.io`
- Server: `103.253.212.181`
- SSH user: `ubuntu`
- Public domain: `codanta.cloud`

## Deployment Files

- [`config/deploy.yml`](../config/deploy.yml)
- [`.kamal/secrets`](../.kamal/secrets)
- [`config/environments/production.rb`](../config/environments/production.rb)
- [`config/database.yml`](../config/database.yml)

## 1. Prepare the VPS

The server should already have:

- Ubuntu `24.04 x86_64`
- Docker installed and running
- Open ports `22`, `80`, and `443`
- SSH access for `ubuntu`

Verify SSH from the local machine:

```bash
ssh ubuntu@103.253.212.181
```

Kamal should use key-based SSH. If SSH still asks for a password, fix `~ubuntu/.ssh/authorized_keys` on the server first.

## 2. Prepare GitHub Container Registry Credentials

Codanta pushes images to `ghcr.io`.

Use a GitHub classic personal access token with:

- `read:packages`
- `write:packages`
- `repo` if your package access still fails

Export the credentials locally before running Kamal:

```bash
export KAMAL_REGISTRY_USERNAME=avidmaulanas
export KAMAL_REGISTRY_PASSWORD=your_github_classic_token
```

Test registry login:

```bash
echo "$KAMAL_REGISTRY_PASSWORD" | docker login ghcr.io -u "$KAMAL_REGISTRY_USERNAME" --password-stdin
```

## 3. Confirm Kamal Configuration

Check [`config/deploy.yml`](../config/deploy.yml).

Important values:

- `image: avidmaulanas/codanta`
- `registry.server: ghcr.io`
- `servers.web: 103.253.212.181`
- `ssh.user: ubuntu`
- `proxy.host: codanta.cloud`
- volume: `codanta_storage:/rails/storage`

Important note:

- Do not set `image` to `ghcr.io/avidmaulanas/codanta` when `registry.server` is already `ghcr.io`, or Kamal can build a duplicated image path like `ghcr.io/ghcr.io/...`.

## 4. Confirm Secrets

Codanta resolves Kamal secrets through [`.kamal/secrets`](../.kamal/secrets):

- `KAMAL_REGISTRY_PASSWORD` from the local shell
- `RAILS_MASTER_KEY` from [`config/master.key`](../config/master.key)

Check the file before deploy:

```bash
cat .kamal/secrets
```

## 5. Confirm Production App Readiness

Before deploy, verify the app boots locally with the production path:

```bash
RBENV_VERSION=3.4.8 SECRET_KEY_BASE_DUMMY=1 RAILS_ENV=production bin/rails db:prepare
RBENV_VERSION=3.4.8 bin/rails runner 'puts :ok'
```

Codanta uses Solid Queue in production, so these files must exist:

- [`config/queue.yml`](../config/queue.yml)
- [`config/recurring.yml`](../config/recurring.yml)
- [`db/queue_schema.rb`](../db/queue_schema.rb)

Without them, the app can boot and then die because `solid_queue_processes` is missing.

## 6. Configure DNS

For the final public host, add these DNS records:

```text
A      @      103.253.212.181
CNAME  www    codanta.cloud
```

Verify on the authoritative nameserver:

```bash
dig @nsid1.rumahweb.com codanta.cloud A
dig @nsid2.rumahweb.net codanta.cloud A
```

Expected result:

```text
codanta.cloud.  14400  IN  A  103.253.212.181
```

Verify public propagation:

```bash
dig @1.1.1.1 codanta.cloud A
dig @8.8.8.8 codanta.cloud A
```

Important note:

- If only `www.codanta.cloud` points to the server but `codanta.cloud` does not, Kamal SSL for `codanta.cloud` will not work.

## 7. Run the First Setup

Run from the local machine:

```bash
bundle install
bundle exec kamal setup
```

`kamal setup` prepares:

- the Docker network
- the Docker volume for SQLite storage
- `kamal-proxy`
- registry login and initial image push

## 8. Deploy the App

For normal deploys:

```bash
bundle exec kamal deploy
```

Useful commands:

```bash
bundle exec kamal details
bundle exec kamal logs
bundle exec kamal shell
bundle exec kamal console
```

## 9. Health Check Behavior

Codanta uses `/up` as the Kamal health check.

Because production forces SSL, [`config/environments/production.rb`](../config/environments/production.rb) must exclude `/up` from HTTP-to-HTTPS redirect:

```ruby
config.ssl_options = { redirect: { exclude: ->(request) { request.path == "/up" } } }
```

Without this, the app may be healthy but Kamal will still fail because `/up` returns `301` instead of `200`.

## 10. Verify the App Is Online

After deploy succeeds, verify:

```bash
curl -I https://codanta.cloud
curl -I https://codanta.cloud/up
```

Expected:

- the main app loads at `https://codanta.cloud`
- `/up` responds successfully

## 11. Troubleshooting

### GHCR push fails with scope error

Typical error:

```text
denied: permission_denied: The token provided does not match expected scopes
```

Fix:

- use a classic GitHub PAT
- add `read:packages` and `write:packages`
- add `repo` if required

### Docker daemon not running locally

Typical error:

```text
Cannot connect to the Docker daemon
```

Fix:

- start OrbStack or Docker Desktop
- confirm `docker info` works
- confirm the active `docker context` is correct

### App fails health check because Solid Queue tables are missing

Typical error:

```text
Could not find table 'solid_queue_processes'
```

Fix:

- run `bin/rails solid_queue:install`
- commit the generated queue files
- deploy again

### `kamal logs` shows no target container

This usually means the latest app container never stayed healthy long enough.

Inspect on the VPS:

```bash
ssh ubuntu@103.253.212.181
docker ps -a
docker logs <failed_container_name>
```

### Domain does not resolve

If:

```bash
dig +short codanta.cloud
```

returns nothing, check:

- the root `A` record for `@`
- the delegated nameservers at the registrar
- the authoritative nameserver response

For a new domain, propagation delay is normal.

## 12. Final Working State

Codanta is online at:

- `https://codanta.cloud`

This deployment uses:

- single-server Kamal
- SQLite persisted in Docker volume `codanta_storage`
- Kamal Proxy for HTTPS
- GHCR for image storage
