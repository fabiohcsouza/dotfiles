# Sencho

A web panel for Docker Compose: start, stop, edit and update stacks, read logs, see what
uses memory. The compose files stay as files on disk. Like Portainer or Dockge.
[Docs](https://docs.sencho.io)

| What     | Where                                                          |
| -------- | -------------------------------------------------------------- |
| Web      | <http://localhost:1852>                                        |
| Stacks   | `~/vms/sencho/stacks`, one folder each; `STACKS_DIR` changes it |
| Data     | volume `sencho_data`: users and settings                       |

It uses the Docker socket, which is the same as root on this machine. It also sees every
container here, not only its own stacks: the stop button works on `win11` too.

## Start

```bash
mkdir -p ~/vms/sencho/stacks
docker compose -f ~/dotfiles/vms/sencho/compose.yml up -d
```

Create the folder first: if Docker makes it, it belongs to root.

Open <http://localhost:1852> right away and create the admin account: until then, whoever
opens it first is the admin.

## Example

```bash
mkdir -p ~/vms/sencho/stacks/hello
cat > ~/vms/sencho/stacks/hello/compose.yaml <<'EOF'
services:
  hello:
    image: caddy:2
    command: caddy respond --listen :80 "hello from Sencho"
    ports:
      - "127.0.0.1:8300:80"
EOF
```

`hello` shows up in the panel. Deploy it there, then `curl http://localhost:8300`.

The labs of this folder are not in the panel's list: their `.env` files are elsewhere, and
Sencho would write in the repo. They still show as running containers.

## Check, logs, stop

```bash
curl -s http://localhost:1852/api/auth/status    # answers: it is up
docker logs -f sencho
docker compose -p sencho down                    # stop; stacks keep running
docker network rm sencho_mesh                    # it makes this one and leaves it
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Better not to publish this one: who gets in owns the server. Use an SSH tunnel:

```bash
ssh -L 1852:127.0.0.1:1852 user@server.example.com
```
