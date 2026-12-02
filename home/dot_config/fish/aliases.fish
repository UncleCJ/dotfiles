# Fish abbreviations from ~/.config/shell/aliases, the shortcut list shared with zsh and bash.
# Sourced by config.fish after PATH is set, so the guards below find Homebrew's tools.
# Its lines are `alias name='expansion'`, optionally behind `command -v X >/dev/null && `.
status is-interactive; or return
set -l file ~/.config/shell/aliases
test -r $file; or return
for line in (string match -r '^(?:command -v \S+ >/dev/null && )?alias \S+=\'.*\'$' <$file)
    set -l guard (string match -r --groups-only '^command -v (\S+) ' -- $line)
    if test -n "$guard"; and not command -q $guard
        continue
    end
    set -l def (string match -r --groups-only 'alias ([^=]+)=\'(.*)\'$' -- $line)
    abbr --add -- $def[1] $def[2]
end
