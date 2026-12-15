# Same PATH and tool settings as ~/.zshrc
if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
    source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
end

set -gx PNPM_HOME $HOME/.local/share/pnpm
set -gx DOTNET_ROOT $HOME/.dotnet
fish_add_path -g $HOME/.local/bin $HOME/bin $HOME/.cargo/bin $HOME/.opencode/bin \
    $DOTNET_ROOT $DOTNET_ROOT/tools $PNPM_HOME $HOME/.nix-profile/bin

set -gx FZF_DEFAULT_OPTS "--color=bg+:#253340,fg+:#b3b1ad,hl:#e6b450,hl+:#ffb454 --color=info:#53bdfa,prompt:#e6b450,pointer:#f07178,marker:#c2d94c --border rounded --padding 1 --margin 0 --preview-window=right:60%"
set -gx FZF_CTRL_T_OPTS "--preview 'bat --color=always --style=numbers --line-range=:200 {} 2>/dev/null || eza --icons {}'"
set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --icons --level=2 {}'"
