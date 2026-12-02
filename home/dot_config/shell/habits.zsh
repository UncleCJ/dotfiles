# Habit hints for zsh: when a typed command matches an old habit in ~/.config/shell/habits,
# print that habit's hint (dimmed, once per shell) before the command runs.
# Sourced by ~/.zshrc. The same list feeds the `habits` scoreboard.

typeset -gA _habit_old _habit_hint _habit_shown
() {
    local file=$HOME/.config/shell/habits name old new hint
    [[ -r $file ]] || return
    while IFS=$'\t' read -r name old new hint; do
        [[ -z $name || $name == \#* ]] && continue
        _habit_old[$name]=$old
        _habit_hint[$name]=$hint
    done <$file
}

_habit_preexec() {
    local name
    for name in ${(k)_habit_old}; do
        (( ${+_habit_shown[$name]} )) && continue
        if [[ $1 =~ ${_habit_old[$name]} ]]; then
            _habit_shown[$name]=1
            print -u2 -r -- $'\e[2m'"tip: ${_habit_hint[$name]}"$'\e[0m'
        fi
    done
}

autoload -Uz add-zsh-hook
add-zsh-hook preexec _habit_preexec
