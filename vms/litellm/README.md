# LiteLLM

One address in front of the Gemini API, in the Anthropic Messages and OpenAI
formats. Claude Code and the Claude desktop extras point at it; it swaps in the
Gemini key. [Docs](https://docs.litellm.ai/docs/anthropic_unified/)

| What   | Where                                                       |
| ------ | ----------------------------------------------------------- |
| API    | <http://localhost:4000>: Anthropic and OpenAI formats       |
| Models | `gemini-4-hydrogen`; `GET /v1/models` lists them            |
| Config | [`config.yaml`](config.yaml), mounted at `/app/config.yaml` |
| Env    | `~/vms/litellm/.env`: master key and `GEMINI_API_KEY`       |

No volume: no database, and the spend is not tracked.

## Start

First time only, it makes the `.env` with a random master key and an empty
`GEMINI_API_KEY`:

```bash
mkdir -p ~/vms/litellm
(umask 077; printf 'LITELLM_MASTER_KEY=sk-%s\nGEMINI_API_KEY=\n' "$(openssl rand -hex 32)" > ~/vms/litellm/.env)
```

Put the Gemini API key after `GEMINI_API_KEY=` in `~/vms/litellm/.env`: the paid
Tier 1 key, on the billing that has the credits. Without it every call answers
"Missing Gemini API key".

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
docker logs -f litellm
docker compose -p litellm down                    # stop; it keeps no data
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also: a new master key in the server's `.env`, the same `GEMINI_API_KEY`, and
the name in Caddy. The proxy holds the Google key and has no rate limit of its own:
a strong master key, or only an SSH tunnel.
