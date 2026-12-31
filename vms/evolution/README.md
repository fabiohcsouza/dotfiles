# Evolution API

Evolution API v2.4.0 for WhatsApp unofficial (`WHATSAPP-BAILEYS`), the official
Cloud API (`WHATSAPP-BUSINESS`), and the universal Evolution Channel (`EVOLUTION`,
inbound `POST /webhook/evolution`). Unofficial mode drives WhatsApp Web and can
get the number banned: use a secondary number.
[Docs](https://docs.evolutionfoundation.com.br)

| What         | Where                                                                           |
| ------------ | ------------------------------------------------------------------------------- |
| Manager      | <http://localhost:8080/manager>: login with `AUTHENTICATION_API_KEY`            |
| API          | <http://localhost:8080>                                                         |
| Key          | `AUTHENTICATION_API_KEY` in `~/vms/evolution/.env`, sent as `apikey` header     |
| License      | Free Evolution Foundation license; `GET /license/status`                        |
| Env          | `~/vms/evolution/.env` (mode 600): DB, Redis, API key, license email, webhooks, logs |
| Volumes      | `instances`, `postgres_data`, `redis_data`                                      |

## Start

Version 2.4 needs a free Evolution Foundation license. Auto-activation via
`EVOLUTION_OPERATOR_EMAIL` is not working right now:
`POST https://license.evolutionfoundation.com.br/v1/register/auto` returns HTTP
401 (`{"code":"UNAUTHORIZED","error":"missing token"}`) even for an
already-registered email with `tier: community`. Activate manually in the
browser:

1. Call `GET http://127.0.0.1:8080/license/register?redirect_uri=http://localhost:8080/manager/license/callback`
   and open the returned `register_url`.
2. Sign in with GitHub; the portal redirects to
   `http://localhost:8080/manager/license/callback?code=...`.
3. The manager callback page needs manager credentials in `localStorage`;
   without them it shows "Credentials not found". In that case, call
   `GET http://127.0.0.1:8080/license/activate?code=<code>` directly (same
   browser/session or `curl`) to activate.
4. Check `GET http://127.0.0.1:8080/license/status` (`active`).

In `~/vms/evolution/.env` (mode 600), set:

- `POSTGRES_*`, `DATABASE_CONNECTION_URI`, `CACHE_REDIS_URI`
- `AUTHENTICATION_API_KEY`
- `EVOLUTION_OPERATOR_EMAIL`
- `WA_BUSINESS_TOKEN_WEBHOOK`, `SERVER_URL`, and log settings

```bash
docker compose --env-file ~/vms/evolution/.env -f ~/dotfiles/vms/evolution/compose.yml up -d
```

## Use

Keep the key in a shell variable:

```bash
export EVOLUTION_KEY="$(sed -n 's/^AUTHENTICATION_API_KEY=//p' ~/vms/evolution/.env)"
```

Integrations:

- `WHATSAPP-BAILEYS`: unofficial, QR scan; risk of ban, use a secondary number.
  Create an instance in the manager and scan the QR (WhatsApp > Linked devices >
  Link a device), or call `POST /instance/connect/<name>`.
- `WHATSAPP-BUSINESS`: official Cloud API with Meta credentials.
- `EVOLUTION`: universal Evolution Channel; any system posts inbound events to
  `/webhook/evolution`.

Create an Evolution Channel instance (`number` must match `^\d+[\.@\w-]+`):

```bash
curl -s http://127.0.0.1:8080/instance/create \
  -H "apikey: $EVOLUTION_KEY" -H 'Content-Type: application/json' \
  -d '{"instanceName":"<name>","number":"<number-id>","qrcode":false,"integration":"EVOLUTION"}'
```

Send an inbound webhook payload (`numberId` must match the instance's `number`,
otherwise Evolution logs `numberId not found`):

```bash
curl -s http://127.0.0.1:8080/webhook/evolution \
  -H 'Content-Type: application/json' \
  -d '{"numberId":"1234567","key":{"remoteJid":"557499879409","fromMe":false,"id":"ABC1234"},"pushName":"David","message":{"conversation":"Hello"},"messageType":"conversation"}'
```

A successful payload returns `{"status":"success"}` and stores the message.
Read stored messages with:

```bash
curl -s -X POST http://127.0.0.1:8080/chat/findMessages/<name> \
  -H "apikey: $EVOLUTION_KEY" -H 'Content-Type: application/json' -d '{}'
```

List instances and events:

```bash
curl -s http://127.0.0.1:8080/instance/fetchInstances -H "apikey: $EVOLUTION_KEY"
```

## Check, logs, stop

```bash
curl -s http://127.0.0.1:8080/license/status   # expects "status":"active"
docker ps --filter name=evolution
docker logs -f evolution-api
docker compose -f ~/dotfiles/vms/evolution/compose.yml down
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also:

- Put Caddy in front and use an SSH tunnel for `/manager`.
- Serve webhooks over HTTPS for the official Cloud API.
- Use new API keys and Postgres passwords in `.env`.
- The ban risk still applies to unofficial `WHATSAPP-BAILEYS` instances.
