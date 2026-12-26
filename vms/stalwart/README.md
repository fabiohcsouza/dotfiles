# Stalwart

A mail server in one program: receives and sends (SMTP), serves the mailboxes (IMAP and
JMAP), filters spam, and has calendar, contacts and files. It has no webmail: that is the
[`bulwark`](../bulwark/) lab. [Docs](https://stalw.art/docs/)

| What           | Where                                                                    |
| -------------- | ------------------------------------------------------------------------ |
| Setup wizard   | <http://localhost:8180/admin>, only until the setup is done              |
| Admin          | <https://mail.localhost:8444/admin>, self-made certificate: accept it once |
| SMTP, receives | `127.0.0.1:1025`                                                         |
| SMTP, sends    | `127.0.0.1:1465`, TLS, with login                                        |
| IMAP           | `127.0.0.1:1993`, TLS                                                    |
| Data           | volumes `stalwart_etc` and `stalwart_data`                               |

Here it only delivers between its own mailboxes. Mail to and from the internet needs a
server with a public address and a domain.

## Start

```bash
docker compose -f ~/dotfiles/vms/stalwart/compose.yml up -d
```

First time only, the setup:

1. Get the temporary password of the user `admin`:

   ```bash
   docker logs stalwart 2>&1 | grep -A4 'bootstrap mode'
   ```

2. Open <http://localhost:8180/admin> and fill in the wizard:

   | Field                                 | Value           |
   | ------------------------------------- | --------------- |
   | Server Hostname                       | `mail.lab.test` |
   | Default Email Domain                  | `lab.test`      |
   | Automatically Obtain TLS Certificate  | off             |
   | Storage, directory, DNS               | as they are     |
   | Log Destination                       | Console         |

3. The last screen shows the password of `admin@lab.test` **once**. Keep it.

4. `docker restart stalwart`. The admin page is now at <https://mail.localhost:8444/admin>.

## Use

- Mailboxes: **Management > Directory > Accounts**, create a user, and add the password
  under **Authentication > Credentials**.
- For the webmail: **Settings > Network > HTTP > Security**, turn on **Permissive CORS
  policy**, and restart.

Send a message from `ana@lab.test` to `bia@lab.test` and read it (`curl` asks for the
passwords):

```bash
printf 'From: ana@lab.test\r\nTo: bia@lab.test\r\nSubject: Hello\r\n\r\nIt works.\r\n' > /tmp/mail.eml
curl -k smtps://localhost:1465 -u ana@lab.test --mail-from ana@lab.test --mail-rcpt bia@lab.test -T /tmp/mail.eml
curl -k 'imaps://localhost:1993/INBOX;MAILINDEX=1' -u bia@lab.test
```

## Check, logs, stop

```bash
docker ps --filter name=stalwart        # "healthy": it is up
docker logs -f stalwart
docker compose -p stalwart down         # stop; the data stays. Stop bulwark first
```

## On a server

Steps for every lab: [Taking a lab to a server](../README.md#taking-a-lab-to-a-server).
Mail asks for more than the others. Before anything, check that the provider opens port 25
(many block it) and lets you set the reverse DNS of the address.

In `~/vms/stalwart/.env`, and start with `--env-file ~/vms/stalwart/.env`:

```bash
STALWART_PUBLIC_URL=https://mail.example.com
MAIL_IP=0.0.0.0
SMTP_PORT=25
SUBMISSION_PORT=465
IMAP_PORT=993
```

- Start from zero there, with the real names in the wizard. It opens through a tunnel:
  `ssh -L 8180:127.0.0.1:8180 user@server.example.com`.
- In the wizard, choose the DNS provider of the domain and give it a token: Stalwart then
  gets its certificate and writes the MX, SPF, DKIM and DMARC records by itself. **Publish
  MX record** replaces the domain's MX: on a domain that already gets mail elsewhere,
  leave it off.
- The proxy points `mail.example.com` at `127.0.0.1:8180`. Then, in **Settings > Network >
  HTTP > General**, set **Client IP source** to `X-Forwarded-For` with 1 hop. Without it,
  one person's wrong passwords ban the proxy, and so everyone.
