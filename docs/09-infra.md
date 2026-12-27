# Infra: esta máquina, VPS, Cloudflare, vault

## Esta máquina (`archlinux`)

| O que | Valor |
| --- | --- |
| Sistema | Arch Linux, kernel 7.3.11 |
| Hardware | Positivo/VAIO VJFE59F11X-B0821H |
| CPU | AMD Ryzen 7 5700U, 16 threads, GPU Radeon integrada (sem dedicada) |
| Memória | 30 GB |
| Desktop | Hyprland no Wayland, sessão COSMIC também instalada |

## VPS Contabo (`vmi3754025`)

| O que | Valor |
| --- | --- |
| SO | Debian 13 (trixie), kernel 6.12 cloud |
| CPU / RAM / disco | 6 núcleos, 11 GB de RAM, 197 GB (9,4 GB usados) |
| IPv4 | `156.67.26.245` |
| Acesso | `ssh contabo`, via túnel Cloudflare (`ssh.fabiohcsouza.dev`, Access) |

Rodando nela: `cloudflared` e `docker` ativos. Servem a VPS: e-mail
(`mail`, JMAP, webmail, CalDAV/CardDAV), sites (`fabiohcsouza.dev`,
`blog`, `gradelivre.dev`) e os serviços internos (Docker, Vault, e-mail), todos
pelo túnel `contabo-vps`. Portas 80 e 443 não respondem de fora.

## Cloudflare

Conta `fabiohcsouza` (plano Free), 3 domínios: `fabiohcsouza.dev`,
`gradelivre.dev`, `lohanapaz.com`. Túnel `contabo-vps`, Access em `ssh`,
`docker`, `vault`, `email`, `webmail`. Worker `lohana-site` em `lohanapaz.com`.
R2: `contabo-backups` (principal), `wsl-backup`, `default` (vazio).

Como os projetos vão para o ar (domínios, túnel, Worker, R2, VPS): [11-cloudflare.md](11-cloudflare.md).
Auditoria completa de 2026-12-26 em `../cloudflare-audit.md` (fora do git deste
repo público; cópia no vault).

## Vault (Obsidian)

`~/vault`: diário em `daily/`, projetos em `projects/`, assuntos em `topics/`,
índice em `Home.md`. Git próprio, sem remoto. O app Obsidian (`obsidian` em
`packages/desktop.txt`) abre a pasta como vault.
