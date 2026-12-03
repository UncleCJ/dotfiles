# Vim: try it, then take what you like

[This vimrc](../../home/dot_vimrc) is the same file chezmoi installs.
It gives you relative line numbers, smart-case search, and four-space
indentation without requiring third-party plugins.

## Try it for one session

From the root of a clone, with Vim installed:

```sh
vim -N -u ./home/dot_vimrc --noplugin -i NONE -n
```

This uses the repo's vimrc instead of yours, without using viminfo or
swap files. No chezmoi setup required.

## Keep one setting

Like smart-case search? Add `set ignorecase smartcase` to your own
vimrc. In your usual Vim session, `:echo $MYVIMRC` shows which vimrc
was loaded, if any. For the whole file, see the
[chezmoi setup and merge guide](../../README.md).
