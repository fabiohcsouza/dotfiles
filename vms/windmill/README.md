# Windmill

Runs scripts and flows: write Python, TypeScript, SQL or Bash in the browser, and Windmill
makes a form for it, queues it, schedules it and gives it a webhook. Like n8n or Airflow,
with code first. [Docs](https://www.windmill.dev/docs)

| What     | Where                                                                    |
| -------- | ------------------------------------------------------------------------ |
| Web      | <http://localhost:8100>                                                  |
| Login    | `admin@windmill.dev`, password `changeme`: the public default, change it |
| Data     | volume `windmill_db` (PostgreSQL)                                        |
| Needs    | 7.5 GB of disk for the images; about 700 MB of memory when idle          |

## Start

The database password is a variable, in `~/vms/windmill/.env`. First time only:

```bash
mkdir -p ~/vms/windmill
(umask 077; printf 'DB_PASSWORD=%s\n' "$(openssl rand -hex 24)" > ~/vms/windmill/.env)
```

```bash
docker compose --env-file ~/vms/windmill/.env -f ~/dotfiles/vms/windmill/compose.yml up -d
```

Code completion in the editor is one more container, with an image of 8.5 GB. To have it,
put `--profile editor` before `up`.

## Example

[`example/check_sites.py`](example/check_sites.py) asks a list of sites for their status.

1. Create a workspace with the id `labs`, and in it a folder `labs`.
2. New script, Python, path `f/labs/check_sites`. Paste the file.
3. **Test**: the form comes from the arguments of `main`, and Windmill installs `httpx2`
   by itself. Then **Deploy**.
4. In the script's page, add a schedule, or call it from outside with a token (account
   settings, **Tokens**):

```bash
curl -s "http://localhost:8100/api/w/labs/jobs/run_wait_result/p/f/labs/check_sites" \
  -H "Authorization: Bearer $WINDMILL_TOKEN" -H 'Content-Type: application/json' \
  -d '{"urls": ["https://example.com"]}'
```

```json
[{"up": true, "url": "https://example.com", "status": 200}]
```

From inside a job, `localhost` is the worker, not this machine.

## Check, logs, stop

```bash
curl -s http://localhost:8100/api/version       # answers: it is up
docker compose -p windmill logs -f windmill_worker
docker compose -p windmill down                 # stop; the data stays
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also:

- Change the default password before the address is public.
- Who can write a script can run code on the server: the worker is a privileged container.
  Give accounts only to people you trust with that.
- More load: `--scale windmill_worker=3`. Each worker may use up to 2 GB.
