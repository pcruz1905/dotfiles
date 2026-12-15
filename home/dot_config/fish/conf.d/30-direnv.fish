# direnv: auto-load per-directory env (.envrc -> nix flake / devenv)
if status is-interactive; and command -q direnv
    direnv hook fish | source
end
