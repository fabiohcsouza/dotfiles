# Evo CRM

Evo CRM Community 1.1.0 (prebuilt images from Docker Hub). Multichannel inbox
(WhatsApp, Instagram, Facebook Messenger, Telegram, SMS, email, Web Widget, API)
with AI agents.
[Docs](https://docs.evolutionfoundation.com.br/self-hosted/index.md)

| What        | Where                                                                  |
| ----------- | ---------------------------------------------------------------------- |
| Frontend    | <http://localhost:5173>                                                |
| CRM API     | <http://localhost:3010>                                                |
| Auth API    | <http://localhost:3011>                                                |
| Core        | <http://localhost:5565>                                                |
| Processor   | <http://localhost:8011>                                                |
| Bot runtime | <http://localhost:8092>                                                |
| EvoFlow     | <http://localhost:3334>                                                |
| Mailhog     | <http://localhost:18025>                                               |
| Internal    | Postgres, Redis, RabbitMQ, ClickHouse stay on the compose network      |
| Login       | `CRM_ADMIN_EMAIL` + `CRM_ADMIN_PASSWORD` in `~/vms/evo-crm/.env`       |
| Env         | `~/vms/evo-crm/.env`: passwords, secrets, tokens, license email, URLs  |
| Volumes     | `postgres_data`, `redis_data`, `auth_storage`, `crm_storage`, `processor_logs`, `clickhouse_data` |

## Start

`~/vms/evo-crm/.env` holds DB/Redis/RabbitMQ/ClickHouse passwords,
Rails/JWT/Doorkeeper/encryption secrets, `EVOAI_CRM_API_TOKEN`,
`AUTH_APIKEY_INTEGRATION_LOCAL`, `BOT_RUNTIME_SECRET`, `AI_PROCESSOR_API_KEY`,
`EVOLUTION_OPERATOR_EMAIL` (shared with [Evolution API](../evolution/) and
[Evolution Go](../evolution-go/)), `CRM_ADMIN_EMAIL`, `CRM_ADMIN_PASSWORD`,
`BACKEND_URL`, and `VITE_*` URLs.

`BACKEND_URL` and `VITE_API_URL` use `http://lvh.me:3010`: the CRM in production
refuses `localhost`/`127.0.0.1` in `BACKEND_URL`, and the frontend CSP allowlists
the `VITE_API_URL` origin. `lvh.me` resolves to `127.0.0.1`; open the UI at
<http://localhost:5173>.

Normal start:

```bash
docker compose --env-file ~/vms/evo-crm/.env -f ~/dotfiles/vms/evo-crm/compose.yml up -d --wait
```

First time only (already done on this machine; needed on a new volume):

1. Start infra and wait healthy (`clickhouse` uses `/usr/bin/clickhouse-client`
   with `CMD` because its image has no `/bin/sh`):

   ```bash
   docker compose --env-file ~/vms/evo-crm/.env -f ~/dotfiles/vms/evo-crm/compose.yml \
     up -d --wait postgres redis mailhog rabbitmq clickhouse
   ```

2. Run the seed sequence with `--no-deps` and `RUN_MIGRATIONS=false` (schema
   load in production needs `DISABLE_DATABASE_ENVIRONMENT_CHECK=1` or Rails
   aborts with `ProtectedEnvironmentError`):

   ```bash
   docker compose --env-file ~/vms/evo-crm/.env -f ~/dotfiles/vms/evo-crm/compose.yml \
     run --rm --no-deps -e RUN_MIGRATIONS=false -e DISABLE_DATABASE_ENVIRONMENT_CHECK=1 \
     evo-crm bundle exec rails db:create db:schema:load

   docker compose --env-file ~/vms/evo-crm/.env -f ~/dotfiles/vms/evo-crm/compose.yml \
     run --rm --no-deps -e RUN_MIGRATIONS=false \
     evo-auth bundle exec rails runner "Dir['db/migrate/*.rb'].sort.map { |f| File.basename(f).split('_').first }.each { |v| begin; ActiveRecord::Base.connection.schema_migration.create_version(v); rescue ActiveRecord::RecordNotUnique; end }"

   docker compose --env-file ~/vms/evo-crm/.env -f ~/dotfiles/vms/evo-crm/compose.yml \
     run --rm --no-deps -e RUN_MIGRATIONS=false \
     evo-crm bundle exec rails db:seed

   docker compose --env-file ~/vms/evo-crm/.env -f ~/dotfiles/vms/evo-crm/compose.yml \
     run --rm --no-deps -e RUN_MIGRATIONS=false \
     evo-auth bundle exec rails db:seed
   ```

   The CRM `schema.rb` already contains the auth tables; once marked, the auth
   entrypoint's `rails db:migrate` is a no-op.

3. Bring up the full stack (`up -d --wait`).

4. Create the `super_admin` user once (password needs uppercase, lowercase,
   digit, and special character; a second call returns 409):

   ```bash
   curl -s http://127.0.0.1:3011/setup/bootstrap \
     -H 'Content-Type: application/json' \
     -d '{"first_name":"...","last_name":"...","email":"...","password":"...","password_confirmation":"..."}'
   ```

5. Activate the license (bootstrap creates the admin only) via a one-time
   browser step:

   ```bash
   curl -s 'http://127.0.0.1:3011/setup/register?redirect_uri=http://localhost:3011/setup/activate' | jq -r .register_url
   ```

   Open the URL and sign in with GitHub OAuth (or fill name and email,
   `CRM_ADMIN_EMAIL`, and use the magic link / Google login). The portal
   redirects to `/setup/activate?code=...` and
   `GET http://127.0.0.1:3011/setup/status` shows `licensed: true`.

   `evolution` and `evolution-go` do not auto-activate from this registration
   right now: `POST https://license.evolutionfoundation.com.br/v1/register/auto`
   returns HTTP 401 (`{"code":"UNAUTHORIZED","error":"missing token"}`) even
   for an already-registered email with `tier: community`. Activate each one
   manually as described in its README.

## Use

Open <http://localhost:5173> and log in with `CRM_ADMIN_EMAIL` and
`CRM_ADMIN_PASSWORD` from `~/vms/evo-crm/.env` (no wizard needed once
bootstrapped). Connect channels and configure AI agents in the UI.
Mailhog at <http://localhost:18025> captures the app's emails.

## Check, logs, stop

```bash
docker ps --filter name=evo-crm
curl -s http://127.0.0.1:3011/health
curl -s http://127.0.0.1:3011/setup/status
curl -s http://127.0.0.1:3010/health/live
curl -s http://127.0.0.1:5565/health
curl -s http://127.0.0.1:8011/health
curl -s http://127.0.0.1:8092/health
curl -s http://127.0.0.1:3334/health
curl -s http://127.0.0.1:5173/health
docker logs -f evo-crm
docker compose -f ~/dotfiles/vms/evo-crm/compose.yml down
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also:

- Put frontend and APIs behind Caddy with TLS.
- Set `FORCE_SSL=true` and real HTTPS URLs for `BACKEND_URL`, `FRONTEND_URL`, and `VITE_*`.
- Replace Mailhog with real SMTP.
- Generate new secrets and passwords in `.env`; images are pinned to `1.1.0`.
