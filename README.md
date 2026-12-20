# dotfiles #

A home directory is a workshop. Over the years it collects the tools you reach for, set up the
way your hands expect them. This repo is mine, written down so it can travel: to a new machine,
to a colleague, to you. Borrow one alias, try one file, or fork the whole bench.

**Just want the good bits?** The [recipes](recipes/README.md) work on their own: Git shortcuts,
a linear-history Git workflow, tmux panes, a vimrc.

## Why bother with the command line

Most of us grew up with windows and touch screens, so a bare prompt can look like a step back.
It turns out to be a step closer. Containers, a Raspberry Pi, the macOS Terminal, Git Bash on
Windows: underneath, they all share one Unix lineage from the 1970s, and the same few tools
work in every one of them. Learn them once and they keep paying.

A small aside on names: what we call "Linux" is mostly the GNU system running on the Linux
kernel. GNU was started in 1983 to build a free Unix; Linux arrived in 1991 as a hobby kernel
and became the one GNU ran on. The difference matters in practice. A Mac has no Linux at all
(its kernel is Darwin's XNU) and ships BSD versions of the tools, which is why this repo
puts GNU `sed` first on the path and installs GNU `coreutils` beside the BSD ones: the flags you
learned on Linux keep working.

## The toolkit, then and now

The classics still carry most of the weight: `grep` to search, `sed` to replace, `sort`,
`find` and `xargs` to run a command on each match, `bash` to glue them together, and regular
expressions throughout. Around them sit `ssh` (keys in an agent, hosts in `~/.ssh/config`),
`tmux` to keep sessions alive, `gpg`, and `vim`.

This repo keeps all of those, and adds the newer tools that grew from the same ideas:

| The habit | Sharper today | Learn it |
| --- | --- | --- |
| `history \| grep` | Ctrl-R with atuin: fuzzy search over every command, with folder and time, secrets filtered out | [lesson 01](showcases/README.md) |
| `cd ../../..` | `z` and `zi`: jump by a part of the name | [lesson 02](showcases/README.md) |
| `find`, `grep` | `fd` and `rg`: fast, sensible defaults, `.gitignore` aware | [lesson 03](showcases/README.md) |
| `git status`, `git log` | short aliases and a linear history | [recipe](recipes/git/README.md), lessons 04 and 07 |
| `vim` | a plugin-free vimrc, and a Neovim with LSP for longer work | [recipe](recipes/vim/README.md), lessons 08 and 09 |
| `screen` | tmux with panes that open in the current folder | [recipe](recipes/tmux/README.md) |

Old habits are stubborn, so the shell helps: type `history | grep` or `cd ../..` and a dimmed
tip suggests the newer way, once per shell (zsh). `habits` counts how often you still use each old
habit ([details](showcases/README.md#making-the-habits-stick)).

The lessons are short recordings, one habit each. Here is the tour:

![The tour: a minute with each part](showcases/00-tour.gif)

Cheat sheets for the classics (coreutils, regular expressions, Bash, tmux, Vim) are in
[cheatsheets/](cheatsheets/README.md), with one written here on shell idioms and TSV.

## How it is kept

The files are managed by [chezmoi](https://www.chezmoi.io): the source lives in `home/`, and
chezmoi installs it into your home directory, with templates where machines differ. The setup is
macOS first. Ubuntu and native Windows are work in progress, so don't deploy the whole tree
there.

## Install and preview

Install Git and chezmoi. On macOS: `brew install chezmoi`. On Ubuntu with
Snap: `sudo snap install chezmoi --classic`. On native Windows:
`winget install twpayne.chezmoi`. For Ubuntu under WSL, install and run
chezmoi inside WSL, separately from native Windows; it can read the Windows
checkout (`chezmoi init --source /mnt/c/Users/NAME/Documents/dotfiles`), so
there is one clone to keep up to date. On Ubuntu the first `chezmoi apply`
installs the packages these files use (apt, and Neovim as a snap; it asks for
`sudo`), a second adds `fd` and `bat` under their usual names, and
`chsh -s /usr/bin/zsh` makes zsh the login shell.

If you don't already use chezmoi, initialize without `--apply`:

```sh
chezmoi init https://github.com/UncleCJ/dotfiles.git
chezmoi managed
chezmoi diff
```

`chezmoi init` asks four questions once and keeps the answers in
`~/.config/chezmoi/chezmoi.toml` (run it again to change them): vi keys
and Vim/Neovim, or nano, arrows and Emacs-style line editing; which
Brewfile parts to add to the minimal one (embedded-dev, cloud, media,
...); whether to include the owner's own setup (the Claude Code
layer, the prompt feeds, medicine reminders, kitty); and whether the
machine has a desktop session of its own (no for WSL, a server or a
headless Pi: then kitty, notifications and the authoring tools stay
out). Tools that need macOS (`ocr`, `vision`, `refill`, launchd agents,
Homebrew) are left out elsewhere; the AI ground rules in
`~/.config/agents/` come with every install.

Already using chezmoi? Keep your existing checkout and copy over the bits
you want. You don't need a second checkout just to borrow an alias.

## Adopt one file without losing existing settings

On macOS or Ubuntu, start with `chezmoi diff ~/.vimrc`. Back up your existing
file if you have one. To keep some settings, run `chezmoi merge ~/.vimrc`
(default: `vimdiff`), or compare the files and use `chezmoi edit ~/.vimrc`.
Save the combined result in the source, not just in the rendered preview
or your home directory. Then check the diff again and apply only that file:

```sh
chezmoi diff ~/.vimrc
chezmoi apply --exclude=scripts ~/.vimrc
```

On native Windows, start by reviewing `chezmoi diff "$HOME/.gitconfig"` in
PowerShell. Before adopting it, check the editor, pager and line-ending
settings. Keep your Git identity and machine-specific overrides in the
included `~/.gitconfig.local`; don't commit credentials or private settings.

## Make it your own and keep getting updates

For changes you want to share across machines, fork the repo and initialize
new machines from your fork. For an existing checkout of this repo, use
`chezmoi git -- remote set-url origin YOUR_FORK_URL` instead of reinitializing.
Commit portable changes in the fork; keep personal overrides local.

On Ubuntu, keep your existing login setup and skip this repo's `.bash_profile`.
On native Windows, use `$PROFILE` in the PowerShell host you use to find your
startup file. Merge in one helper at a time rather than replacing the profile.
In your fork, use `home/.chezmoiignore` to select paths by platform, and `.tmpl`
files when a shared target needs different contents on different platforms.

To sync the fork, run `chezmoi cd`. With a clean working tree on your fork's `main`, replay
your commits on top of this repo's (add the remote only the first time):

```sh
git remote add upstream https://github.com/UncleCJ/dotfiles.git
git pull --rebase upstream main
```

Resolve any conflicts, `git rebase --continue`, then review `chezmoi diff` and apply only your
chosen targets. Push with `git push --force-with-lease origin main`: the rebase rewrote your
commits. On other machines, `chezmoi update --apply=false` pulls without deploying; preview and
apply your chosen files separately.
