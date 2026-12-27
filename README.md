# dotfiles

[![test](https://img.shields.io/github/actions/workflow/status/fabiohcsouza/dotfiles/test.yml?branch=master&label=test)](https://github.com/fabiohcsouza/dotfiles/actions/workflows/test.yml)
[![release](https://img.shields.io/github/v/release/fabiohcsouza/dotfiles)](https://github.com/fabiohcsouza/dotfiles/releases/latest)
[![license](https://img.shields.io/github/license/fabiohcsouza/dotfiles)](LICENSE)

![~/dotfiles in shell colors, with a block cursor](docs/assets/images/banner.png)

My setup for Arch Linux: Hyprland, zsh and bash, Helix and Neovim, Zellij,
Alacritty, and Helium as the browser (Firefox for when it fails). On WSL it is
the same, without the desktop. Each folder is a GNU Stow package; there is no
framework around them.

Site: [fabiohcsouza.dev/projects/dotfiles](https://fabiohcsouza.dev/projects/dotfiles).

![The desktop in tokyo-night: Noctalia's bar on the wallpaper, its icons in the theme's colors, fastfetch in Alacritty](docs/assets/images/01-desktop.webp)

One command, `theme <name>`, recolors everything. Each picture below is in a
different theme.

| The menus (`Super+R`), catppuccin | The theme picker (`Super+Ctrl+T`), gruvbox |
| --------------------------------- | ------------------------------------------ |
| ![The menus panel at Apps: a tab for each menu, the list, and the app under the cursor with its icon and command](docs/assets/images/03-launcher.webp) | ![The theme picker: the themes with their colors in circles, and a terminal painted with the one under the cursor](docs/assets/images/04-theme.webp) |
| **The keys (`Super+/`), nord** | **The wallpapers (`Super+Ctrl+W`), everforest** |
| ![The Keys tab: each key binding, its keys as caps and lit on a drawn keyboard](docs/assets/images/06-keys.webp) | ![The Wallpapers tab: the picture under the cursor and the colors found in it](docs/assets/images/07-wallpapers.webp) |
| **The control center, rose-pine** | **Its System tab, kanagawa** |
| ![The control center at Home: the Arch logo, the player, the clock, the switches](docs/assets/images/02-control-center.webp) | ![The control center's System tab: CPU, memory, GPU and network graphs](docs/assets/images/05-system.webp) |

## New machine

```bash
git clone https://github.com/fabiohcsouza/dotfiles ~/dotfiles
cd ~/dotfiles && ./install.sh
```

`install.sh` installs the packages, links everything into `$HOME`, makes the
home folders, makes Helium open links, sets the first theme, makes zsh the
login shell and starts the services. Every step is safe to run again, and runs
alone too: `./install.sh links`.

A file that is already where a link goes (a `~/.bashrc` you wrote by hand) moves
to `~/.local/state/dotfiles/backup/<date>/`. Compare, keep what you need,
delete the rest.

On WSL, `install.sh` leaves the desktop out by itself. A bare Arch on WSL starts
with `setup/arch-wsl.sh`: see [WSL](docs/08-wsl.md).

These are my own settings: if you take them, put your name and email in
`git/.gitconfig` first.

## Docs

Every key, command and script is in [`docs/`](docs/). On the desktop, the menus
panel searches the same pages: `Super+F1` for the docs, `Super+/` for the
Hyprland keys, `Super+Shift+/` for the snippets.

| Page | What is in it |
| ---- | ------------- |
| [Desktop](docs/01-desktop.md) | Hyprland keys, launcher, bar, lock, keyboards |
| [Shell](docs/02-shell.md) | Keys, aliases, functions, snippets |
| [Terminal](docs/03-terminal.md) | Alacritty, Zellij, the dev layout, yazi, lazygit, herdr |
| [Editors](docs/04-editors.md) | Helix, Neovim, Vim |
| [Themes](docs/05-themes.md) | Switching, shape, font and icons, adding one, how it works |
| [Scripts](docs/06-scripts.md) | `install.sh`, the scripts, `dots`, `panel`, `launcher` |
| [AI](docs/07-ai.md) | Claude Code, opencode, shared skills, images and text, local models |
| [WSL](docs/08-wsl.md) | Arch on WSL from the bare image, `windows`, PowerShell |
| [Infra](docs/09-infra.md) | This machine, the Contabo VPS, Cloudflare, the vault |
| [Noctalia](docs/10-noctalia.md) | The desktop shell: bar, notifications, pop-ups, launcher, `panel` |
| [Cloudflare](docs/11-cloudflare.md) | Domains, tunnel, Worker, R2 and how a project goes live |

What is still to do: [TODO.md](TODO.md).

## Layout

| Folder | Links | Notes |
| ------ | ----- | ----- |
| `shell` | `~/.config/shell/` | env, aliases, functions and tools, shared by zsh and bash |
| `zsh` | `~/.zshenv`, `~/.zshrc`, `~/.zsh_plugins.txt` | plugins through antidote |
| `bash` | `~/.bashrc`, `~/.bash_profile`, `~/.inputrc` | |
| `starship` | `~/.config/starship.toml` | the prompt of both shells |
| `git` | `~/.gitconfig` | delta as the pager |
| `helix` | `~/.config/helix/` | |
| `nvim` | `~/.config/nvim/init.lua` | one file: built-in LSP and completion, a few plugins |
| `vim` | `~/.vimrc` | no plugins |
| `zellij` | `~/.config/zellij/` | `dev` opens the dev layout |
| `alacritty` | `~/.config/alacritty/` | the desktop only |
| `hyprland` | `~/.config/{hypr,noctalia,uwsm}/`, `~/.local/bin/` | the desktop only; `screenshot`, `wallpaper`, `keyboard-layout`, `workspace`, `window-move`, `pomodoro`, `power-profile`, `nightlight`, `bar`, `panel`, `launcher` |
| `themes` | `~/.config/themes/` | palettes and templates of `theme` |
| `bin` | `~/.local/bin/`, `~/.local/lib/dots/` | `dots`, `theme`, `update`, `docs`, `keys`, `claude-mcp`, `claude-pending`; the lib they share (one file per `dots` command, the pickers, the parts of `theme`) |
| `wsl` | `~/.local/bin/` | only on WSL: `browser`, `windows` |
| `claude` | `~/.claude/` | CLAUDE.md, settings, hooks, agents, skills, rules, MCP servers |
| `opencode` | `~/.config/opencode/` | |
| `agents` | `~/.agents/` | the contract, rules and skills shared by Claude and opencode; `models/models.yaml` for which model does what |
| `systemd` | `~/.config/systemd/user/` | `claude-codex.service`, the Codex proxy at `localhost:18765` |
| others | `atuin`, `bat`, `ccusage`, `fastfetch`, `glow`, `herdr`, `lazygit`, `mise`, `pet`, `yazi` | |

Not linked:

- `packages/`: the pacman, AUR and desktop lists
- `docs/`
- `extensions/`: the Claude Desktop theme plugin
- `windows/`: the Windows side of WSL, copied by `windows push`
- [`vms/`](vms/README.md): test labs in Docker (Windows 11, SIP servers and others)
- `setup/`: `arch-wsl.sh`, run as root before `install.sh`, and `test.sh`, the checks

`.stowrc` links file by file (`--no-folding`): the folders in `$HOME` stay real,
so what the apps write next to their config never lands in the repo.

Helium keeps no config here: its profile (`~/.config/net.imput.helium`) holds
the history, cookies and passwords, so it stays out of a public repo. Flags, if
one is ever needed, go in `~/.config/helium-browser-flags.conf`, one per line.
