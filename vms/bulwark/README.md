# Bulwark

Webmail for Stalwart: mail, calendar, contacts and files in the browser. It keeps no mail
of its own, everything is in the [`stalwart`](../stalwart/) lab.
[Docs](https://bulwarkmail.org/docs)

| What     | Where                                                              |
| -------- | ------------------------------------------------------------------ |
| Web      | <http://localhost:3100>                                            |
| Login    | a mailbox of Stalwart: `ana@lab.test` and its password             |
| Data     | volume `bulwark_data`: settings only                               |

## Start

The `stalwart` lab first, with its setup done, a mailbox created and the **Permissive CORS
policy** on. Then:

```bash
docker compose -f ~/dotfiles/vms/bulwark/compose.yml up -d
```

Open <https://mail.localhost:8444> once in the same browser and accept the certificate.
The page talks to Stalwart directly, only over HTTPS, and without that the login says "We
can't reach the mail server".

## Check, logs, stop

```bash
curl -s http://localhost:3100/api/health    # "healthy": it is up
docker logs -f bulwark
docker compose -p bulwark down              # stop; the settings stay
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
In `~/vms/bulwark/.env`, and start with `--env-file ~/vms/bulwark/.env`:

```bash
JMAP_SERVER_URL=https://mail.example.com
```

The proxy points `webmail.example.com` at `127.0.0.1:3100`.
