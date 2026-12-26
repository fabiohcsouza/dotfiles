# Vaultwarden

A password manager server. It speaks the Bitwarden protocol, so the official Bitwarden
apps and browser extension work with it, and it uses about 10 MB of memory.
[Docs](https://github.com/dani-garcia/vaultwarden/wiki)

| What     | Where                                                                        |
| -------- | ---------------------------------------------------------------------------- |
| Web      | <https://localhost:8201>, with a self-made certificate: accept it once       |
| HTTP     | `127.0.0.1:8200`, only for a proxy: the web vault refuses to work without HTTPS |
| Data     | volume `vaultwarden_data`                                                    |

## Start

```bash
mkdir -p ~/vms/vaultwarden
echo 'SIGNUPS_ALLOWED=true' > ~/vms/vaultwarden/.env    # first time only
```

```bash
docker compose --env-file ~/vms/vaultwarden/.env -f ~/dotfiles/vms/vaultwarden/compose.yml up -d
```

## Use

1. Open <https://localhost:8201>, **Create account**. The master password cannot be
   recovered: nobody else has it.
2. Close the sign-ups: put `SIGNUPS_ALLOWED=false` in the `.env` and run the start
   command again.
3. In the extension or app, choose **Self-hosted** at the login and give the server's
   address. They need a certificate they trust. The local one is signed by:

```bash
docker cp vaultwarden-https:/data/caddy/pki/authorities/local/root.crt ~/vms/vaultwarden/root.crt
```

The admin page (`/admin`) is off. [How to turn it on](https://github.com/dani-garcia/vaultwarden/wiki/Enabling-admin-page).

## Check, logs, stop

```bash
curl -sk https://localhost:8201/alive       # answers a date: it is up
docker logs -f vaultwarden
docker compose -p vaultwarden down          # stop; the data stays
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Here also:

- In the `.env`: `DOMAIN=https://vault.example.com` and `SIGNUPS_ALLOWED=false`. Create
  your account first, with sign-ups open for that minute.
- Start only the server, without the local HTTPS: end the command with
  `up -d vaultwarden`. The proxy points at `127.0.0.1:8200`.
- Back up the volume before trusting it with real passwords, and test the restore.
