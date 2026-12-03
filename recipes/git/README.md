# Git aliases

[The alias file](../../home/dot_gitconfig-aliases) is plain Git config.
It sets no identity, editor, pager, or workflow defaults and needs no
shell scripts or extra tools.

| Alias | What it does |
| --- | --- |
| `git st` | Run `git status`. |
| `git br` | Run `git branch`, with any arguments you pass. |
| `git co` | Run `git checkout`: it can switch branches or restore paths. |
| `git logg -10` | Show ten commits as a graph with refs, relative dates, and authors. |
| `git conflicts` | List unmerged paths without staging anything. |

## Try it once

From the root of this checkout, in Bash, Zsh, or PowerShell:

```sh
git -c include.path="$PWD/home/dot_gitconfig-aliases" --no-pager logg -5
```

The include applies only to that invocation. To see which aliases you
already have and where they come from, run:

```sh
git config --show-origin --get-regexp '^alias\.'
```

## Keep what you like

For just one or two aliases, copy those lines into an `[alias]` section in
your existing Git config. For the whole set, save the file next to your
existing Git config as `.gitconfig-aliases` and add:

```gitconfig
[include]
    path = .gitconfig-aliases
```

Git resolves the path relative to the config file containing the include.
Keep your own aliases after the include if you want them to take precedence.
A copied file is yours to edit; it won't change when this repo updates.

## If you already manage Git with this repo

Review and apply both `~/.gitconfig-aliases` and `~/.gitconfig` together.
The shared config includes the aliases before `~/.gitconfig.local`.
