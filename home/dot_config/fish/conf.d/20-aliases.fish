# The aliases from ~/.zshrc. Abbreviations expand when typed, so history shows the real command.
status is-interactive; or return

alias ls 'eza --icons --group-directories-first'
alias ll 'eza -l --icons --group-directories-first --git'
alias la 'eza -la --icons --group-directories-first --git'
alias lt 'eza --tree --icons --level=2'
alias l 'eza -l --icons'
alias cat 'bat --paging=never --style=plain'
alias catn 'bat --style=numbers'

abbr -a .. 'cd ..'
abbr -a ... 'cd ../..'
abbr -a .... 'cd ../../..'
abbr -a g git
abbr -a gs 'git status'
abbr -a gl 'git log --oneline --graph --decorate -20'
abbr -a gd 'git diff'
abbr -a gc 'git commit'
abbr -a gp 'git push'
abbr -a lg lazygit
abbr -a dk lazydocker
abbr -a ports 'ss -tulnp'
abbr -a myip 'curl -s ifconfig.me'
abbr -a weather 'curl -s wttr.in?format=3'
abbr -a reload 'exec fish'
