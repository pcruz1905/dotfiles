# dotfiles

My CachyOS desktop, managed with [chezmoi](https://www.chezmoi.io/).

<!-- Screenshot placeholder: add docs/screenshot.png and link it here. -->

## What is inside

- **Hyprland 0.57**, configured in Lua (`~/.config/hypr/hyprland.lua` plus one file per
  topic in `~/.config/hypr/config/`). Animations are calm and fast: ease out for things
  entering or leaving, ease in-out for things already on screen, everything under
  300 ms, no bounce.
- **Noctalia** shell (bar, launcher, panels, lock screen) with the **Dracula** palette.
  Noctalia generates the kitty and Ghostty colour themes from that palette.
- **Terminals**: kitty and Ghostty, JetBrainsMono Nerd Font.
- **Shell**: zsh with starship, fzf, zoxide, eza, bat and direnv. tmux with
  tmux-sessionizer.
- **Editor**: Neovim, based on ThePrimeagen's
  [init.lua](https://github.com/ThePrimeagen/init.lua) with my own changes. VS Code
  settings.
- **Scripts** in `~/.local/bin`: `clone` (clones `owner/repo` into
  `~/repos/<owner>/<repo>`) and `tmux-sessionizer`.
- **Packages**: `packages/pacman.txt` (repo packages) and `packages/aur.txt` (AUR),
  installed by a chezmoi script with `paru`. `packages/system.txt` lists kernel,
  firmware, bootloader and storage packages from this machine for reference only; they
  are not installed, so a new machine keeps what its installer chose.

## Layout

```
home/        the chezmoi source state (see .chezmoiroot)
packages/    package lists
```

## Restore on a new machine

1. Install CachyOS with the Hyprland desktop, then:

   ```sh
   sudo pacman -S --needed chezmoi git github-cli
   gh auth login
   chezmoi init --apply pcruz1905/dotfiles
   ```

   chezmoi asks for the email to use in `~/.gitconfig`, then installs the package lists
   and writes the configs.

2. Switch the login shell to zsh and log in again:

   ```sh
   chsh -s /usr/bin/zsh
   ```

3. Commit signing expects an SSH key at `~/.ssh/signing-only.pub` and an
   `~/.ssh/allowed_signers` file. Create or restore those yourself; they are not in this
   repository.

## Not in this repository, on purpose

- **Secrets and identity**: `~/.ssh`, `~/.gnupg`, `~/.config/gh`, `~/.cloudflared`,
  `~/.npmrc`. Keys and tokens never go in a public repository.
- **Claude Code config** (`~/.claude`, `~/.claude.json`): kept private.
- **Generated files**: the Noctalia colour themes for kitty and Ghostty, Noctalia state,
  shell history, caches.
- **App data**: browser profiles, Discord, VS Code state other than `settings.json`.
- **Machine setup notes and one-off scripts**: personal, and not reusable as they are.
- **Backups** (`*.bak*`) left behind while editing configs.
