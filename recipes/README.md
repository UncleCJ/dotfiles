# Recipes

A recipe is one part of these dotfiles that works on its own: a real file from `home/`, the same
one chezmoi installs here, and a page on how to try it once and keep what you like. No chezmoi
setup or profile replacement needed; each assumes the tool itself is installed.

| Recipe | File | What you get |
| --- | --- | --- |
| [Git shortcuts](git/README.md#shortcuts) | `home/dot_gitconfig-aliases` | `git st`, `git logg`, `git amend` and other plain aliases |
| [Git linear history](git/README.md#linear-history) | `home/dot_gitconfig-linear` | pull with rebase, fast-forward-only merges, `git ri` and `git onto` |
| [tmux panes](tmux/README.md) | `home/dot_config/tmux/panes.conf` | splits in the current folder, `prefix h/j/k/l` between panes |
| [Vim](vim/README.md) | `home/dot_vimrc` | a plugin-free vimrc: comma leader, smart-case search |
| [Ground rules for an AI agent](agents/README.md) | `home/dot_config/agents/ground-rules.md` | how to work, for any assistant or agent: pasteable, with a routing table for what goes where |
| [Page Notes](page-notes/README.md) | `home/dot_local/share/page-notes/` | a console snippet that saves a page's rows as CSV, one rule per site |

To make a new one, move a coherent part of a config into its own file, have the full config
include it (Git `[include]`, tmux `source-file`), and add its page here.
