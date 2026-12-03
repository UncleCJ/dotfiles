# Pick a piece

Try these from the root of a local clone. Each recipe assumes you already
have the relevant app installed. No chezmoi setup or profile replacement
is required.

## Vim: try the settings for one session

[The Vim config](../home/dot_vimrc) uses a comma leader, smart-case search,
and four-space indentation, with no plugin dependencies.

```sh
vim -N -u ./home/dot_vimrc --noplugin -i NONE -n
```

This uses the repo's vimrc for one session without reading or writing
viminfo or creating swap files. To keep only the parts you like, copy those
lines into your own vimrc. In a normal Vim session, `:echo $MYVIMRC` shows
which user vimrc Vim loaded, if any.

If you want chezmoi to manage it instead, see the [setup guide](../README.md).
On macOS or Linux, `chezmoi source-path ~/.vimrc` shows where to edit it:
`.chezmoiroot` points to `home/`, and chezmoi reads `dot_vimrc` as `.vimrc`.

## tmux: split panes in the current directory

The [pane bindings](tmux/panes.conf) make the usual split keys keep the
current pane's working directory and add `prefix h/j/k/l` to move around.
They don't require the repo's theme, clipboard helpers, or status scripts.
Try them on macOS or Linux (including WSL), from outside tmux:

```sh
tmux -L dotfiles-panes -f "$PWD/recipes/tmux/panes.conf" new-session
```

This starts a separate tmux server. To keep the recipe, copy the bindings
you want into your existing tmux config. Check for key conflicts first:
for example, `prefix l` will move right instead of switching to the last
window. Copied lines are yours to edit and won't change on upstream updates.
