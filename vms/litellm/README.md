# LiteLLM

One address in front of the Gemini, Anthropic, Alibaba Token Plan Pro and OpenRouter
APIs, in the Anthropic Messages and OpenAI formats. Claude Code and the Claude desktop
extras point at it; it swaps in the provider keys.
[Docs](https://docs.litellm.ai/docs/anthropic_unified/)

| What     | Where                                                               |
| -------- | ------------------------------------------------------------------- |
| API      | <http://localhost:4000>: Anthropic and OpenAI formats               |
| UI       | <http://localhost:4000/ui>: login `UI_USERNAME` + `UI_PASSWORD`     |
| Models   | [`config.yaml`](config.yaml); `GET /v1/models` lists them           |
| Config   | [`config.yaml`](config.yaml), mounted at `/app/config.yaml`         |
| Env      | `~/vms/litellm/.env`: master key, UI login, provider keys, `DATABASE_URL` |
| Postgres | [`postgres`](../postgres/) lab, database `litellm`                  |

## Start

Start the [`postgres`](../postgres/) lab first.

First time only, create the `litellm` database and make `~/vms/litellm/.env`:

```bash
docker exec postgres createdb -U postgres litellm
mkdir -p ~/vms/litellm
(umask 077; printf 'LITELLM_MASTER_KEY=sk-%s\nUI_USERNAME=admin\nUI_PASSWORD=\nGEMINI_API_KEY=\nANTHROPIC_API_KEY=\nOPENROUTER_API_KEY=\nALIBABA_API_KEY=\nDATABASE_URL=\n' "$(openssl rand -hex 32)" > ~/vms/litellm/.env)
```

In `~/vms/litellm/.env`, set:

- `UI_USERNAME` and `UI_PASSWORD`: Admin UI login. With `UI_PASSWORD` unset, the
  master key is accepted as the password. Env credentials are for bootstrapping; to
  turn them off after creating a database `proxy_admin` user, set
  `general_settings.disable_env_credential_login: true`.
- `GEMINI_API_KEY`: the paid Tier 1 key, on the billing that has the credits. Without it
  the Gemini models answer with a missing-key error.
- `ANTHROPIC_API_KEY`: Anthropic API key. The Claude models fail until it is set.
- `OPENROUTER_API_KEY`: OpenRouter key.
- `ALIBABA_API_KEY`: Token Plan Pro key, used against the OpenAI-compatible endpoint
  `https://token-plan.ap-southeast-1.maas.aliyuncs.com/compatible-mode/v1`.
- `DATABASE_URL`: `postgresql://postgres:<password>@postgres:5432/litellm`, with the
  password from `~/vms/postgres/.env`.

```bash
docker compose --env-file ~/vms/litellm/.env -f ~/dotfiles/vms/litellm/compose.yml up -d
```

After changing the `.env`, add `--force-recreate` to the start command.

## Models

`config.yaml` holds the chat models, grouped by provider:

| Provider | Models |
| --- | --- |
| Gemini API | `gemini-4-hydrogen`, `gemini-4-neon`, `gemini-4-carbon`, `gemini-helium`, `gemini-pro-latest` |
| Anthropic API | `claude-fable-5-2`, `claude-opus-5-6`, `claude-sonnet-5-6`, `claude-haiku-5-5` |
| Alibaba Token Plan Pro | `qwen3.8-flash`, `qwen3.8-max`, `qwen4-max`, `glm-5.4`, `deepseek-v4.1-flash`, `deepseek-v4-pro` |
| OpenRouter | `openrouter-auto`, `openrouter-auto-code`, `grok-4.20`, `kimi-k3.2-flash`, `kimi-k3.1-pro`, `minimax-m4`, `mistral-5-flash`, `gpt-6-luna`, `gpt-6.2-sol`, `gpt-6.3-astra` |

The Gemini API lists `gemini-4-argon`, but rejects it for new accounts; use
`gemini-4-carbon`. Alibaba media models (image, video, audio) stay out of the chat
list. On OpenRouter, `anthropic/claude-mythos-5.2` needs a BYOK key and was left out.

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
key, and any `model_name` shown by `/v1/models`.

### Claude Code

```bash
set -a; . ~/vms/litellm/.env; set +a
export ANTHROPIC_BASE_URL=http://127.0.0.1:4000
export ANTHROPIC_AUTH_TOKEN="$LITELLM_MASTER_KEY"
export ANTHROPIC_MODEL=gemini-4-hydrogen   # any model_name from GET /v1/models
claude
```

## Check, logs, stop

```bash
curl -s http://127.0.0.1:4000/health/liveliness   # "I'm alive!"
curl -s http://127.0.0.1:4000/health/readiness    # database connected
docker logs -f litellm
docker compose -p litellm down                    # stop; the data stays in postgres
```

UI: open <http://localhost:4000/ui> and log in with `UI_USERNAME` and `UI_PASSWORD`
from `~/vms/litellm/.env`.

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also: the [`postgres`](../postgres/) lab and its `postgres` network go on the same
server, started first with the `litellm` database created. Use a new master key, a
strong `UI_PASSWORD`, a `DATABASE_URL` with the server's Postgres password, the same
provider keys (`GEMINI_API_KEY`, `ANTHROPIC_API_KEY`, `OPENROUTER_API_KEY`,
`ALIBABA_API_KEY`), and the name in Caddy. The proxy holds the provider keys and has no
rate limit of its own: a strong master key, or only an SSH tunnel.
