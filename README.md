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
- **Shell**: fish in kitty and Ghostty, with starship, fzf, zoxide (`cd` jumps to
  folders you have visited), atuin on Ctrl+R, eza, bat and direnv. zsh stays the login shell, with the same
  tools, and sets the session environment. tmux with
  tmux-sessionizer.
- **Files**: yazi (`y` in fish, which stays in the folder you quit in).
- **Editor**: Neovim, based on ThePrimeagen's
  [init.lua](https://github.com/ThePrimeagen/init.lua) with my own changes. VS Code
  settings.
- **Scripts** in `~/.local/bin`: `clone` (clones `owner/repo` into
  `~/repos/<owner>/<repo>`) and `tmux-sessionizer`.
- **Packages**: `packages/pacman.txt` (repo packages) and `packages/aur.txt` (AUR),
  installed by a chezmoi script with `paru`. `packages/system.txt` lists kernel,
  firmware, bootloader and storage packages from this machine for reference only; they
  are not installed, so a new machine keeps what its installer chose.
- **Nix** for dev tooling, through home-manager (`nix/`): nix-direnv, so a project's
  `use flake` dev shell is cached and opens instantly; `nh` for switching and a weekly
  store cleanup; `,` to run any program once without installing it; devenv. Desktop
  configs stay in chezmoi.
- **Tuning** (`system/etc/`): the scx_lavd scheduler from sched-ext, which follows the
  power profile; performance on the charger and balanced on battery, where
  power-profiles-daemon lowers CPU power by itself; Nix store deduplication and the
  nix-community binary cache.

## Layout

```
home/        the chezmoi source state (see .chezmoiroot)
packages/    package lists
nix/         home-manager flake
system/etc/  files copied into /etc by hand
system/mesh/ self-hosted headscale mesh with a WARP exit node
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

3. Install Nix (multi-user), copy the system files, and apply the home-manager flake:

   ```sh
   sh <(curl -L https://nixos.org/nix/install) --daemon
   sudo cp -r system/etc/. /etc/
   sudo systemctl restart nix-daemon
   sudo systemctl enable --now scx_loader paccache.timer
   sudo udevadm control --reload
   ln -s ~/repos/personal/dotfiles/nix ~/.config/home-manager
   nix run home-manager/master -- switch --flake ~/repos/personal/dotfiles/nix#pedroc
   ```

   After that, `nh home switch` applies changes to `nix/`.

4. Commit signing expects an SSH key at `~/.ssh/signing-only.pub` and an
   `~/.ssh/allowed_signers` file. Create or restore those yourself; they are not in this
   repository.

## After the restore

- **Spotify** starts hidden; `Super + º` shows and hides it.
- **Screensaver** comes on after 5 idle minutes and the monitor turns off later. No lock.
- **Mesh** (see `system/mesh/`): on the PC, `mesh-ddns` keeps the DNS record on the home
  IP and `mesh-backup` takes an encrypted backup of headscale. They read
  `~/.config/mesh/env` (`MESH_ZONE`, `MESH_NAME`, `MESH_SSH`) and
  `~/.config/mesh-backup/password`; create both, then
  `systemctl --user enable --now mesh-ddns.timer mesh-backup.timer`.
- **Break glass**: `breakglass.service` switches to the normal connection when the exit
  node or the mesh DNS stops working, and back when it recovers. By hand: `breakglass`
  and `breakglass off`. It reads `MESH_EXIT` and `MESH_DNS` from `~/.config/mesh/env`.
  Enable it, and the tray icon, with
  `systemctl --user enable --now breakglass.service tailscale-systray.service`.
- **Backups**: `home-backup.timer` sends an encrypted backup of the home folder and a copy
  of the KeePassXC vault to the home server every day. To restore on a new machine, get
  the vault from `/var/lib/pc-backups/keepass/` on the server, open it with the master
  password, and put its "Mesh backup key" entry in `~/.config/mesh-backup/password`; then
  `home-backup restic restore latest --target <dir>`.
- **DNS from the mesh** needs systemd-resolved to own `/etc/resolv.conf`:
  `sudo ln -sfn /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf`.
- **Firefox** uses `system/etc/firefox/policies/policies.json`: DNS-over-HTTPS off, so it
  goes through the mesh's ad blocking.

## Not in this repository, on purpose

- **Secrets and identity**: `~/.ssh`, `~/.gnupg`, `~/.config/gh`, `~/.cloudflared`,
  `~/.npmrc`. Keys and tokens never go in a public repository.
- **Claude Code config** (`~/.claude`, `~/.claude.json`): kept private.
- **Generated files**: the Noctalia colour themes for kitty and Ghostty, Noctalia state,
  shell history, caches.
- **App data**: browser profiles, Discord, VS Code state other than `settings.json`.
- **Machine setup notes and one-off scripts**: personal, and not reusable as they are.
- **Backups** (`*.bak*`) left behind while editing configs.
