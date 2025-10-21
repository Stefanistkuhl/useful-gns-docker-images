set fish_greeting ""

set -gx EDITOR nano

if status --is-interactive
    zoxide init --cmd cd fish | source

    if test "$PLAIN_FISH" != "1"
        starship init fish | source
    end

    abbr ip 'ip -c'
    alias ls='eza'
end

if test "$PLAIN_SHELL" = "1"
    set fish_greeting ""
    exec bash --norc
end

function plain
    set -l arg $argv[1]
    if test "$arg" = "--fish"
        env PLAIN_FISH=1 fish
    else
        bash --norc
    end
end
