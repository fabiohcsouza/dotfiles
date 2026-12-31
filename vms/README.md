# Test labs

Machines and servers for tests, in Docker. One folder each, with its `compose.yml`.
Not linked into `$HOME`: run them from here. Each folder's README says what the
lab needs and how to start, use, check and stop it; agents get here through the
`labs` skill.

| Folder                      | What it is                                              |
| --------------------------- | ------------------------------------------------------- |
| [`asterisk`](asterisk/)     | Asterisk 22: SIP over UDP, TCP and TLS, echo and digits |
| [`freeswitch`](freeswitch/) | FreeSWITCH 1.10: SIP over UDP and TCP, echo and digits  |
| [`rtpengine`](rtpengine/)   | RTPengine 12: a media relay, driven by the ng protocol  |
| [`sipp`](sipp/)             | SIPp: a scripted SIP peer that answers or calls         |
| [`win11`](win11/)           | Windows 11 with SSH, on KVM                             |
| [`macos`](macos/)           | macOS 15 on KVM, on the screen in the browser           |

Services I try here before they go to a server:

| Folder                        | What it is                                       | Address                    |
| ----------------------------- | ------------------------------------------------ | -------------------------- |
| [`windmill`](windmill/)       | Scripts and flows, with schedules and webhooks   | <http://localhost:8100>    |
| [`sencho`](sencho/)           | A web panel for Docker Compose                   | <http://localhost:1852>    |
| [`9router`](9router/)         | One API address in front of several AI providers | <http://localhost:20128>   |
| [`litellm`](litellm/)         | Anthropic and OpenAI formats in front of Gemini  | <http://localhost:4000>    |
| [`postgres`](postgres/)       | Shared Postgres for the labs, one database each  | <http://127.0.0.1:5432>    |
| [`stalwart`](stalwart/)       | Mail server                                      | <https://mail.localhost:8444/admin> |
| [`bulwark`](bulwark/)         | Webmail for Stalwart                             | <http://localhost:3100>    |
| [`vaultwarden`](vaultwarden/) | Password manager for the Bitwarden apps          | <https://localhost:8201>   |
| [`openwa`](openwa/)           | WhatsApp HTTP API, with a dashboard              | <http://localhost:2785>    |
| [`evolution`](evolution/)       | Evolution API v2: Baileys, Cloud API and the Evolution Channel | <http://localhost:8080/manager> |
| [`evolution-go`](evolution-go/) | Evolution Go: WhatsApp, newsletters and communities            | <http://localhost:8081/manager> |
| [`evo-crm`](evo-crm/)           | Evo CRM Community: multichannel inbox and AI agents            | <http://localhost:5173>         |

All of them are containers. The SIP and RTP ones use the host network
(`network_mode: host`), so they answer on this machine's own address, as if installed
on it: SIP and SDP carry addresses inside the message, which Docker's port mapping
breaks.

This repo is public. Only definitions live here; disks, keys, `.env` files, logs
and captures stay in `~/vms/<lab>/`. A password is a variable in `compose.yml`
(`${LAB_PASSWORD:?}`), never a value, and addresses are local or from the
documentation ranges (`192.0.2.0/24`). Ports open on `127.0.0.1` only, unless the
lab needs the host network.

The services keep their data in Docker volumes. `docker compose down` leaves it;
`down -v` deletes it. They start again with Docker until stopped.

## Taking a lab to a server

The same `compose.yml` runs there. The ports stay on `127.0.0.1`, and
[Caddy](https://caddyserver.com/docs/install), installed on the server, is the only one
open to the internet and gets the certificates:

1. Point the DNS name at the server. Open ports 80 and 443.

2. Clone this repo there, make the lab's `.env` with new passwords, and start it.

3. Add the name to `/etc/caddy/Caddyfile` and run `sudo systemctl reload caddy`:

   ```caddyfile
   vault.example.com {
       reverse_proxy 127.0.0.1:8200
   }
   ```

4. Read "On a server" in the lab's README: each one has something to change.

A panel only I use needs no public name:
`ssh -L 1852:127.0.0.1:1852 user@server` brings it to this machine.

To take the data too, stop the lab and copy each of its volumes. From here:

```bash
(umask 077; docker run --rm -v vaultwarden_data:/v:ro caddy:2 tar cz -C /v . > ~/vms/vaultwarden/data.tgz)
```

On the server, before the first start, with the file already there:

```bash
docker run --rm -i -v vaultwarden_data:/v caddy:2 tar xz -C /v < ~/vms/vaultwarden/data.tgz
```

The file holds everything the lab knows, passwords included: it never goes in
the repo.
