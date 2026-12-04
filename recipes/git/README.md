# Git

Two files of plain Git config, each usable on its own. Neither sets an identity, editor or pager.

## Shortcuts

[dot_gitconfig-aliases](../../home/dot_gitconfig-aliases) holds aliases only:

| Alias | Runs |
| --- | --- |
| `git st`, `git br`, `git co` | `status`, `branch`, `checkout` |
| `git logg -10` | ten commits as a graph with refs, relative dates and authors |
| `git cam MSG` | `commit -a -m MSG` |
| `git amend` | add staged changes to the last commit, keeping its message |
| `git amendm MSG` | the same, with a new message |
| `git pushf` | `push --force-with-lease` |
| `git rh` | `reset --hard`: discards uncommitted changes to tracked files |
| `git move`, `git copy`, `git cloner` | `mv`, `cp`, `clone --recursive` |

## Linear history

[dot_gitconfig-linear](../../home/dot_gitconfig-linear) changes how Git behaves: `pull` rebases,
`merge` only fast-forwards (rebase first, then merge), fixup commits squash themselves in a
rebase, and conflict resolutions are remembered (`rerere`). With it come aliases for rebasing a
branch, in POSIX shell (Git for Windows brings one):

| Alias | Does |
| --- | --- |
| `git trunk` | the branch others grow from: origin's default branch, else `main` |
| `git base` | where this branch left the trunk |
| `git ri` | `rebase -i` of this branch's own commits, without moving it onto newer trunk commits |
| `git onto NEW [OLD]` | move this branch's own commits onto NEW |
| `git conflicts` | list files with merge or rebase conflicts |
| `git resolved` | stage them once fixed |

## Try it once

From the root of a clone, in Bash, Zsh or PowerShell:

```sh
git -c include.path="$PWD/home/dot_gitconfig-aliases" --no-pager logg -5
```

```sh
git -c include.path="$PWD/home/dot_gitconfig-linear" base
```

The include applies to that one command. To see the aliases you already have and where they
come from: `git config --show-origin --get-regexp '^alias\.'`

## Keep it

For one or two aliases, copy the lines into an `[alias]` section of your Git config. For a whole
file, save it next to your `~/.gitconfig` (as `.gitconfig-aliases` or `.gitconfig-linear`) and
add:

```gitconfig
[include]
    path = .gitconfig-aliases
```

Git resolves the path relative to the file holding the include. Anything set after the include
wins, so your own aliases can follow it. A copied file is yours; it won't change when this repo
does.
