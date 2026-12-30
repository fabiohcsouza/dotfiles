# LiteLLM

One address in front of the Gemini API, in the Anthropic Messages and OpenAI
formats. Claude Code and the Claude desktop extras point at it; it swaps in the
Gemini key. [Docs](https://docs.litellm.ai/docs/anthropic_unified/)

| What   | Where                                                       |
| ------ | ----------------------------------------------------------- |
| API      | <http://localhost:4000>: Anthropic and OpenAI formats             |
| UI       | <http://localhost:4000/ui>: login `admin` + `LITELLM_MASTER_KEY`  |
| Models   | `gemini-4-hydrogen`; `GET /v1/models` lists them                  |
| Config   | [`config.yaml`](config.yaml), mounted at `/app/config.yaml`       |
| Env      | `~/vms/litellm/.env`: master key, `GEMINI_API_KEY`, `DATABASE_URL` |
| Postgres | [`postgres`](../postgres/) lab, database `litellm`                |

## Start

Start the [`postgres`](../postgres/) lab first.

First time only, create the `litellm` database and make `~/vms/litellm/.env`:

```bash
docker exec postgres createdb -U postgres litellm
mkdir -p ~/vms/litellm
(umask 077; printf 'LITELLM_MASTER_KEY=sk-%s\nGEMINI_API_KEY=\nDATABASE_URL=\n' "$(openssl rand -hex 32)" > ~/vms/litellm/.env)
```

In `~/vms/litellm/.env`, set:

- `GEMINI_API_KEY`: the paid Tier 1 key, on the billing that has the credits. Without it
  every call answers "Missing Gemini API key".
- `DATABASE_URL`: `postgresql://postgres:<password>@postgres:5432/litellm`, with the
  password from `~/vms/postgres/.env`.

```bash
docker compose --env-file ~/vms/litellm/.env -f ~/dotfiles/vms/litellm/compose.yml up -d
```

After changing the `.env`, add `--force-recreate` to the start command.

## Use

The master key goes in `x-api-key` (Anthropic) or `Authorization: Bearer` (OpenAI).
Without it the proxy answers 401.

```bash
set -a; . ~/vms/litellm/.env; set +a
curl -s http://127.0.0.1:4000/v1/messages \
  -H "x-api-key: $LITELLM_MASTER_KEY" -H 'anthropic-version: 2023-06-01' \
  -H 'content-type: application/json' \
  -d '{"model":"gemini-4-hydrogen","max_tokens":100,"messages":[{"role":"user","content":"Responda: ok"}]}'
```

The OpenAI format is `/v1/chat/completions` and `/v1/models`, same key as a Bearer
token.

A client that speaks Anthropic takes `http://127.0.0.1:4000` as the base URL (no
`/v1`) and the master key as its API key. In the Claude desktop extras: base URL
`http://127.0.0.1:4000`, models URL `http://127.0.0.1:4000/v1/models`, the master
key, model `gemini-4-hydrogen`.

Neon is not here: on the Gemini API it is paid only. On the subscription it goes
through `agy acp` (`gemini-4-neon`).

## Check, logs, stop

```bash
curl -s http://127.0.0.1:4000/health/liveliness   # "I'm alive!"
curl -s http://127.0.0.1:4000/health/readiness    # database connected
docker logs -f litellm
docker compose -p litellm down                    # stop; the data stays in postgres
```

UI: open <http://localhost:4000/ui> and log in with `admin` and `LITELLM_MASTER_KEY`.

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also: the [`postgres`](../postgres/) lab and its `postgres` network go on the same
server, started first with the `litellm` database created. Use a new master key and a
`DATABASE_URL` with the server's Postgres password, the same `GEMINI_API_KEY`, and the name
in Caddy. The proxy holds the Google key and has no rate limit of its own: a strong master
key, or only an SSH tunnel.
