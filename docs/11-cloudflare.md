# Cloudflare e publicação

Conta Cloudflare `fabiohcsouza`, plano Free, com três domínios registrados na
própria Cloudflare: `fabiohcsouza.dev`, `gradelivre.dev` e `lohanapaz.com`. Os
três têm renovação automática, trava de transferência e privacidade. A
auditoria de 2026-12-26 e as pendências ficam no vault
(`~/vault/topics/cloudflare-audit.md`), fora deste repositório público.

## Como um projeto vai para o ar

São dois caminhos. Site estático vai para um Worker; aplicação em Docker vai
para a VPS e entra pelo túnel.

### Worker (site estático)

O `lohanapaz.com` funciona assim: o Astro gera os arquivos estáticos e o Worker
`lohana-site` serve os assets e responde ao `POST /event` (Analytics Engine). O
push na `main` roda o CI no GitHub Actions e o Cloudflare Workers Builds, que
publica. O domínio está em `routes`, no `wrangler.jsonc`; no DNS ficam registros
`AAAA 100::` com proxy só para o Redirect Rule do `www`, que redireciona 301
para a raiz. Tudo cabe nos planos grátis.

Detalhes: `~/projects/lohanapaz-site/docs/INFRA.md`.

### Docker na VPS, pelo túnel

O `fabiohcsouza.dev` (site e blog) e o `gradelivre.dev` são imagens
`ghcr.io/fabiohcsouza/<projeto>`, publicadas pelo CI. A VPS não constrói nada:
tem uma pasta com o `compose.yml` do projeto e o `.env` (o stack no Sencho) e
roda o container escutando só em `127.0.0.1`. O `cloudflared` da VPS, no túnel
`contabo-vps`, leva cada hostname até a porta local.

| Hostname | Destino na VPS | Entrada |
| --- | --- | --- |
| `fabiohcsouza.dev`, `www` | `127.0.0.1:8001` | aberto |
| `blog.fabiohcsouza.dev` | `127.0.0.1:8002` | aberto |
| `gradelivre.dev` | `127.0.0.1:8003` | aberto |
| `ssh`, `docker`, `vault`, `email`, `webmail` | portas locais | Access |
| `cal`, `jmap`, `mta-sts` | `127.0.0.1:18080`, só os caminhos do serviço | aberto |
| qualquer outro | nada | 404 |

Portas 80 e 443 da VPS não respondem de fora. O Access (Zero Trust) pede login
pela organização GitHub `fabiohcsouza-dev`. Os hostnames do túnel ficam no
painel da Cloudflare, não no repositório.

### Projeto novo

1. O CI do projeto publica a imagem em `ghcr.io/fabiohcsouza/<nome>`, pública
   para a VPS baixar sem login. No `fabiohcsouza-site` isso está em
   `docs/deploy.md`; no `grade-livre`, em `docs/development.md`.
2. Na VPS, a pasta com o `docker/compose.yml` e o `.env` (`chmod 600`) e
   `docker compose up -d`.
3. No painel da Cloudflare: túnel `contabo-vps` → Public Hostname → o domínio
   para `http://localhost:<porta>`.
4. Se o serviço não for público, crie o app de Access antes de expor o hostname.
   O `admin` do site (mensagens e assinantes, `127.0.0.1:8004`) ainda não tem
   hostname; quando tiver (`admin.fabiohcsouza.dev`), só atrás do Access
   (`docs/deploy.md#admin`).

Site estático sem servidor: Worker com static assets, como o `lohanapaz.com`.

## Serviços da conta

- **Túnel `contabo-vps`:** saudável, 4 conexões, `cloudflared` 2026.11.0,
  configurado no painel. Destinos na tabela acima.
- **Access:** app `Default` para os cinco hostnames internos, sessão de 24 h,
  login GitHub e código por e-mail.
- **Worker `lohana-site`:** o único Worker. Pages, KV, D1, Durable Objects,
  Queues e o resto não são usados.
- **R2:** `contabo-backups` (backup principal da VPS), `wsl-backup` e `default`
  (vazio). Nenhum bucket é público.
- **E-mail:** o `fabiohcsouza.dev` é servido pelo Stalwart na VPS. O `mail` é um
  A direto no IP; MX, SPF, DKIM, DMARC, MTA-STS e TLSA ficam no DNS. SMTP não
  passa pelo proxy, então os nomes de e-mail ficam sem proxy. O `lohanapaz.com`
  usa o Email Routing: `contato@` encaminha para o Gmail.
- **Turnstile:** 2 widgets (`lohanapaz.com` e `fabiohcsouza-site`). **Web
  Analytics:** 3 sites. **Alertas:** 1 de abuso (denúncia de site) e 3 de
  orçamento.

## Onde conferir

- Auditoria e o que melhorar: `~/vault/topics/cloudflare-audit.md`.
- Esta máquina e VPS: [09-infra.md](09-infra.md).
- Deploy do site: `~/projects/fabiohcsouza-site/docs/deploy.md`.
- Infra do `lohanapaz.com`: `~/projects/lohanapaz-site/docs/INFRA.md`.
