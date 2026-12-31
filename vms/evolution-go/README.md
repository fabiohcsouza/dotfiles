# Evolution Go

Evolution Go 0.7.3 (whatsmeow, unofficial). Higher-performance alternative to
[Evolution API](../evolution/) for WhatsApp instances, with groups, newsletters
(canais: broadcast only, only admins post), and communities. Unofficial client,
so WhatsApp can ban the number: use a secondary number.
[Docs](https://docs.evolutionfoundation.com.br/evolution-go/)

| What         | Where                                                                           |
| ------------ | ------------------------------------------------------------------------------- |
| API          | <http://localhost:8081>                                                         |
| Manager      | <http://localhost:8081/manager/login>: API URL `http://localhost:8081` + `GLOBAL_API_KEY` |
| Swagger      | <http://localhost:8081/swagger/index.html>                                      |
| Key          | `GLOBAL_API_KEY` in `~/vms/evolution-go/.env`, sent as `apikey` header          |
| Instance hdr | `instanceId` header (the instance UUID) on instance routes                      |
| License      | Free Evolution Foundation license; `GET /license/status`                        |
| Env          | `~/vms/evolution-go/.env`: API key, license email, DB vars, `WEBHOOK_URL`, logs |
| Volumes      | `data`, `logs`, `postgres_data`                                                 |

## Start

Same Evolution Foundation licensing as [Evolution API](../evolution/), except
auto-activation via `EVOLUTION_OPERATOR_EMAIL` is not working right now:
`POST https://license.evolutionfoundation.com.br/v1/register/auto` returns HTTP
401 (`{"code":"UNAUTHORIZED","error":"missing token"}`) even for an
already-registered email with `tier: community`. Activate manually in the
browser:

1. Call `GET http://127.0.0.1:8081/license/register?redirect_uri=http://localhost:8081/manager/license/callback`
   and open the returned `register_url`.
2. Sign in with GitHub; the portal redirects to
   `http://localhost:8081/manager/license/callback?code=...`. Unlike Evolution
   API, this callback activates even without a manager login.
3. Check `GET http://127.0.0.1:8081/license/status` (`active`).

In `~/vms/evolution-go/.env`, set `GLOBAL_API_KEY`, `EVOLUTION_OPERATOR_EMAIL`,
`POSTGRES_PASSWORD`, `POSTGRES_AUTH_DB`, `POSTGRES_USERS_DB`, `WEBHOOK_URL`, and
log settings. [`init-db.sql`](init-db.sql) creates `evogo_auth` and `evogo_users`
on first start.

```bash
docker compose --env-file ~/vms/evolution-go/.env -f ~/dotfiles/vms/evolution-go/compose.yml up -d
```

## Use

Keep the key in a shell variable:

```bash
export EVOGO_KEY="$(sed -n 's/^GLOBAL_API_KEY=//p' ~/vms/evolution-go/.env)"
```

Create an instance and connect it (or scan the QR in the manager). In 0.7.3,
`POST /instance/create` requires a `token` UUID (docs call it optional, but
omitting it returns `{"error":"token is required"}`):

```bash
curl -s http://127.0.0.1:8081/instance/create \
  -H "apikey: $EVOGO_KEY" -H 'Content-Type: application/json' \
  -d '{"name":"<name>","token":"<uuid>"}'

curl -s http://127.0.0.1:8081/instance/connect \
  -H "apikey: $EVOGO_KEY" -H "instanceId: <uuid>" -H 'Content-Type: application/json' \
  -d '{"immediate":true}'
```

Store generated instance tokens in `~/vms/evolution-go/.env` (for example,
`RADAR_GO_INSTANCE_TOKEN` for the created instance).

Newsletters and communities (headers `apikey` and `instanceId`):

```bash
# Create, list, subscribe newsletters
curl -s http://127.0.0.1:8081/newsletter/create \
  -H "apikey: $EVOGO_KEY" -H "instanceId: <uuid>" -H 'Content-Type: application/json' \
  -d '{"name":"...","description":"..."}'
curl -s http://127.0.0.1:8081/newsletter/list \
  -H "apikey: $EVOGO_KEY" -H "instanceId: <uuid>"
curl -s -X POST http://127.0.0.1:8081/newsletter/subscribe \
  -H "apikey: $EVOGO_KEY" -H "instanceId: <uuid>" -H 'Content-Type: application/json' \
  -d '{...}'

# Create a community
curl -s http://127.0.0.1:8081/community/create \
  -H "apikey: $EVOGO_KEY" -H "instanceId: <uuid>" -H 'Content-Type: application/json' \
  -d '{"communityName":"..."}'
```

## Check, logs, stop

```bash
curl -s http://127.0.0.1:8081/server/ok        # expects {"status":"ok"}
curl -s http://127.0.0.1:8081/license/status   # expects "status":"active"
docker ps --filter name=evolution-go
docker logs -f evolution-go
docker compose -f ~/dotfiles/vms/evolution-go/compose.yml down
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also:

- Put Caddy in front and use an SSH tunnel for `/manager`.
- Serve webhooks over HTTPS.
- Use new keys and Postgres passwords in `.env`.
