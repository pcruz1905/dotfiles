function y --description 'Open yazi and stay in the folder it was quit in'
    set -l tmp (mktemp -t yazi-cwd.XXXXXX)
    command yazi $argv --cwd-file=$tmp
    set -l dir (command cat -- $tmp)
    if test -n "$dir" -a "$dir" != "$PWD" -a -d "$dir"
        builtin cd -- $dir
    end
    command rm -f -- $tmp
end
