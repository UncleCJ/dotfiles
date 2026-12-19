# Prompt after oh-my-zsh's flazz theme, as zsh has it: host :: the last three folders, the git
# branch in <>, and % (# as root). The right side is fish_right_prompt.
function fish_prompt
    set -l path $PWD
    if string match -q -- "$HOME*" $PWD
        set path "~"(string sub -s (math (string length -- $HOME) + 1) -- $PWD)
    end
    set -l last3 (string match -r --groups-only '^.+/([^/]+/[^/]+/[^/]+)$' -- $path)
    and set path $last3
    set -l branch
    if command -q git
        set branch (git symbolic-ref --short -q HEAD 2>/dev/null
            or git rev-parse --short -q HEAD 2>/dev/null)
    end

    echo -n (prompt_hostname)
    set_color -o magenta; echo -n ' :: '; set_color normal
    set_color green; echo -n "$path "
    if test -n "$branch"
        set_color -o cyan; echo -n "<$branch> "
    end
    if fish_is_root_user
        set_color -o red; echo -n '#'
    else
        set_color -o blue; echo -n '%'
    end
    set_color normal; echo -n ' '
end
