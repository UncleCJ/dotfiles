# tmux: panes

[panes.conf](../../home/dot_config/tmux/panes.conf) makes the usual split keys (`prefix "` and
`prefix %`) open in the current pane's folder, and adds `prefix h/j/k/l` to move between panes.
It needs nothing else from this repo.

## Try it once

From the root of a clone, outside tmux, on macOS or Linux (WSL included):

```sh
tmux -L recipe -f "$PWD/home/dot_config/tmux/panes.conf" new-session
```

This starts a separate tmux server with only these bindings; `exit` the last pane to end it.

## Keep it

Copy the lines you want into your `~/.tmux.conf`, or save the file and add
`source-file ~/.config/tmux/panes.conf`. Check for conflicts first: `prefix l` moves right
instead of going to the last window (`prefix ;` still goes to the last pane).
