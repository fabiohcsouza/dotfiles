# Postgres

Shared Postgres for the labs. One database per service.

| What    | Where                                                     |
| ------- | --------------------------------------------------------- |
| Port    | `127.0.0.1:5432`                                          |
| Env     | `~/vms/postgres/.env`: `POSTGRES_PASSWORD`                |
| Data    | volume `postgres_data`                                    |
| Network | `postgres`, joined as `external: true` by client labs     |

## Start

First time only, make `~/vms/postgres/.env` with a random password:

```bash
mkdir -p ~/vms/postgres && chmod 700 ~/vms/postgres
(umask 077; printf 'POSTGRES_PASSWORD=%s\n' "$(openssl rand -hex 24)" > ~/vms/postgres/.env)
```

Start the container:

```bash
docker compose --env-file ~/vms/postgres/.env -f ~/dotfiles/vms/postgres/compose.yml up -d
```

## Use

Create one database per service:

```bash
docker exec postgres createdb -U postgres <db>
```

From another container, join the `postgres` network in its `compose.yml` and connect to
`postgres:5432`:

```yaml
networks:
  postgres:
    external: true
```

From the host, connect to `127.0.0.1:5432`.

## Check, logs, stop

```bash
docker exec postgres pg_isready -U postgres
docker logs -f postgres
docker compose -p postgres down         # stop; the data stays
docker compose -p postgres down -v      # stop and delete the data
```

Stop client labs before stopping Postgres.

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Use a new `POSTGRES_PASSWORD` in `~/vms/postgres/.env`. The port stays on `127.0.0.1:5432`
with no Caddy entry. To carry the data over, copy `postgres_data` as described there.
