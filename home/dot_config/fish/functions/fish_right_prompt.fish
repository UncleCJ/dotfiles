# The right side of the flazz prompt (fish_prompt.fish): <<< in vi normal mode, and a failed
# command's exit status
function fish_right_prompt
    set -l rc $status
    if test "$fish_key_bindings" = fish_vi_key_bindings; and test "$fish_bind_mode" = default
        set_color -o magenta; echo -n '<'; set_color normal
        set_color magenta; echo -n '<< '
    end
    if test $rc -ne 0
        set_color red; echo -n "$rc ↵"
    end
    set_color normal
end
