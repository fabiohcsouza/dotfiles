# OpenWA

A self-hosted WhatsApp HTTP API for a local app to send and receive messages,
with a dashboard on the same port. It drives WhatsApp Web through an unofficial
client, so WhatsApp can restrict or ban the number: use a secondary number.
[Project](https://github.com/rmyndharis/OpenWA)

| What     | Where                                                              |
| -------- | ------------------------------------------------------------------ |
| Web      | <http://localhost:2785>                                            |
| API      | `http://localhost:2785/api`                                        |
| Key      | `API_MASTER_KEY` in `~/vms/openwa/.env`, sent as `X-API-Key`       |
| Data     | volume `openwa_data`: SQLite, sessions, media and plugins          |
| Needs    | 2.3 GB disk for the image; ~130 MB of memory idle                 |

## Start

The admin API key is a variable, in `~/vms/openwa/.env`, at least 32 characters.
First time only:

```bash
mkdir -p ~/vms/openwa
(umask 077; printf 'API_MASTER_KEY=%s\n' "$(openssl rand -hex 32)" > ~/vms/openwa/.env)
```

```bash
docker compose --env-file ~/vms/openwa/.env \
  -f ~/dotfiles/vms/openwa/compose.yml up -d
```

## Use

The API needs the key in the `X-API-Key` header. Keep it in a shell variable:

```bash
export OPENWA_KEY="$(sed -n 's/^API_MASTER_KEY=//p' ~/vms/openwa/.env)"
```

1. Create a session (`name`: letters, digits and hyphens, 3 to 50 characters):

```bash
curl -s http://localhost:2785/api/sessions \
  -H "X-API-Key: $OPENWA_KEY" -H 'Content-Type: application/json' \
  -d '{"name": "local-app"}'
```

The answer has an `id`: the session id used below.

2. Start it:

```bash
curl -s -X POST http://localhost:2785/api/sessions/SESSION_ID/start \
  -H "X-API-Key: $OPENWA_KEY"
```

3. Pair the phone. Either open <http://localhost:2785>, sign in with the key,
   and scan the QR code from WhatsApp > Linked devices > Link a device, or fetch
   the QR as JSON:

```bash
curl -s http://localhost:2785/api/sessions/SESSION_ID/qr -H "X-API-Key: $OPENWA_KEY"
```

The `qrCode` field is a `data:image/png;base64,...` URL. The status goes from `qr_ready`
to `ready` when the phone accepts it. Some accounts are asked for a passkey by WhatsApp
and cannot link: nothing on OpenWA fixes that.

4. List the sessions:

```bash
curl -s http://localhost:2785/api/sessions -H "X-API-Key: $OPENWA_KEY"
```

5. Send a text. `chatId` is the phone with its country code, digits only, plus `@c.us`
   (`<country-code><number>@c.us`); a group is `<group-id>@g.us`:

```bash
curl -s http://localhost:2785/api/sessions/SESSION_ID/messages/send-text \
  -H "X-API-Key: $OPENWA_KEY" -H 'Content-Type: application/json' \
  -d '{"chatId": "<country-code><number>@c.us", "text": "Hello from OpenWA"}'
```

Calls without a key get a 401. To check which chats a session knows, use
`GET /api/sessions/SESSION_ID/chats`; to find a number, use
`GET /api/sessions/SESSION_ID/contacts/check/<number>`. The rest of the routes
are in `docs/06-api-specification.md` in the
[project](https://github.com/rmyndharis/OpenWA).

The upstream clone read before writing this lab is in `~/vms/openwa/src`.

## Check, logs, stop

```bash
curl -s http://localhost:2785/api/health                        # no key needed
curl -s -o /dev/null -w '%{http_code}\n' http://localhost:2785/api/sessions
curl -s -o /dev/null -w '%{http_code}\n' http://localhost:2785/api/sessions \
  -H "X-API-Key: $OPENWA_KEY"                                   # 200
docker logs -f openwa
docker compose -p openwa down                       # stop; the data stays
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also:

- Put a new `API_MASTER_KEY` in the `.env` before the first start, and change
  `CSP_UPGRADE_INSECURE_REQUESTS` to `true` (or drop it) behind an HTTPS proxy.
- The key travels in a header: the API and dashboard need HTTPS on any public address.
- The dashboard can pair and send from the linked number: restrict who reaches it.
