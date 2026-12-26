# 9Router

One address in front of several AI providers. Claude Code, Codex, Cursor and others point
at it, and it picks the provider, falls back to the next when a limit is hit, and counts
the use. [Project](https://github.com/decolua/9router)

| What     | Where                                                        |
| -------- | ------------------------------------------------------------ |
| Web      | <http://localhost:20128>                                     |
| API      | `http://localhost:20128/v1`, in the OpenAI format            |
| Data     | volume `9router_data`: providers, keys and history           |

## Start

The first password is a variable, in `~/vms/9router/.env`. Without one, 9Router would use
a public default (`123456`), so the lab does not start without it. First time only:

```bash
mkdir -p ~/vms/9router
(umask 077; printf 'INITIAL_PASSWORD=%s\n' "$(openssl rand -hex 12)" > ~/vms/9router/.env)
```

```bash
docker compose --env-file ~/vms/9router/.env -f ~/dotfiles/vms/9router/compose.yml up -d
```

## Use

1. Sign in with the password from the `.env`.
2. Add a provider, with its key or its login.
3. Create a key for the API in the dashboard. Calls without one get a 401.

```bash
curl -s http://localhost:20128/v1/models -H "Authorization: Bearer $NINEROUTER_KEY"
```

In a client, the base URL is `http://localhost:20128/v1` and the key is that one.

Some providers do not allow a subscription login (instead of an API key) in other tools:
read their terms before connecting one, the account is what is at risk.

## Check, logs, stop

```bash
curl -s http://localhost:20128/api/health    # {"ok":true}: it is up
docker logs -f 9router
docker compose -p 9router down               # stop; the data stays
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
The proxy points at `127.0.0.1:20128`. It holds the keys of every provider: a strong
password, or no public address at all and an SSH tunnel.
