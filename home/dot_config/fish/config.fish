# Interactive fish for kitty and Ghostty. zsh stays the login shell and sets the session environment.
if status is-interactive
    set -g fish_greeting

    starship init fish | source
    fzf --fish | source
    atuin init fish | source
    zoxide init fish --cmd cd | source
end
