# showcases/

Short recorded lessons on using these dotfiles, one habit each, as scripted
[VHS](https://github.com/charmbracelet/vhs) tapes. Each `.tape` is the source; `tape render`
builds a GIF to watch and a `.txt` transcript (the screen after each command) to read or diff.
The transcripts are committed; GIFs stay local (`.gitignore`) until they get a home.

Lessons 00–05 run in `dotsandbox`, a temporary home with only this repo's dotfiles plus a few
folders, history entries and a git repo (`_sandbox.tape`), so they look the same on any
machine. Lesson 06 reads your real home.

| Lesson | Shows |
|---|---|
| `00-tour` | a minute with each part |
| `01-history` | Ctrl-R (atuin) instead of `history \| grep` |
| `02-jumping` | `z`, `zi`, `..`, `...` instead of `cd` chains |
| `03-finding` | `fd`, `rg`, `bat` |
| `04-git` | `gs`, `gap`, `gcm`, `gca`, `gcf`, `grc`, `gpf`, `lg` |
| `05-editing` | vi keys, Ctrl-X Ctrl-E, command corrections |
| `06-chezmoi` | changing a setting: `chezmoi edit`/`apply`/`re-add` |

## Watching and rebuilding

    cd ~/Documents/dotfiles/showcases
    tape render -f            # all lessons (a few minutes); or: tape render 02-jumping
    open 02-jumping.gif       # or read 02-jumping.txt

Rebuild after changing an alias or tool, then `git diff *.txt` shows what changed on screen.

## Making the habits stick

Watching once is not enough; two things keep the new habits in front of you:

- **Tips while typing**: typing an old habit (`history | grep`, `git status`, `cd`, `find`, …)
  prints a dimmed tip, once per shell (`~/.config/shell/habits.zsh`, zsh only).
- **The monthly count**: `habits` (or `habits 7`) counts each old habit against its
  replacement in zsh's history and marks those still mostly old. Rewatch that lesson.

Both read one list, `~/.config/shell/habits`: add a line there when a lesson teaches something new.

## A new lesson

`tape new 07-topic`, then replace its start with the `Require`/`Set` lines and
`Source _sandbox.tape` used by the others. Narrate with typed comments
(`Type "# why this matters" Enter`): they show in the GIF and in the transcript.
