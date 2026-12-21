# showcases/

Short recorded lessons on using these dotfiles, one habit each, as scripted
[VHS](https://github.com/charmbracelet/vhs) tapes. Each `.tape` is the source; `tape render`
builds a GIF to watch and a `.txt` transcript (the final screen as plain text) to read or diff.
Both are committed. The lessons wear the Office look of the kitty config (`_theme.tape`, a
copy of `~/.config/kitty/office.conf`): generic and light, so they read anywhere.

![The tour: a minute with each part](00-tour.gif)

They serve three purposes:

- **Showing** the dotfiles to others, in a GIF rather than a description.
- **Adopting** them myself: a lesson per habit, backed by tips while typing and a monthly count
  (below), against the inertia of commands typed hundreds of times.
- **Discussing** terminal experience with an AI: a transcript is a few hundred bytes of plain
  text that shows exactly what is on screen, cheaper and more precise than a screenshot or a
  description, and `git diff` on it shows what a change to the dotfiles changed on screen.

A lesson should fit one screen (raise `Height` if not), since the transcript keeps only the last.

Lessons 00–05 and 07–14 run in `dotsandbox`, a temporary home with only this repo's dotfiles
plus a few folders, history entries and a git repo (`_sandbox.tape`), so they look the same on
any machine. Neovim's plugins are the exception: `dotsandbox` clones this Mac's installed ones
in, so `09-neovim` and 11–14 need them installed (start `nvim` once). Lesson 06 reads your real home;
lesson 10 needs macOS (`ocr`, `vision`). Lesson 15 is plain PowerShell without a profile (`pwsh`,
on any platform; `brew install powershell` on the Mac).

| Lesson | Shows | Watch | Read |
|---|---|---|---|
| `00-tour` | a minute with each part | [GIF](00-tour.gif) | [text](00-tour.txt) |
| `01-history` | Ctrl-R (atuin) instead of `history \| grep` | [GIF](01-history.gif) | [text](01-history.txt) |
| `02-jumping` | `z`, `zi`, `..`, `...` instead of `cd` chains | [GIF](02-jumping.gif) | [text](02-jumping.txt) |
| `03-finding` | `fd`, `rg`, `bat` | [GIF](03-finding.gif) | [text](03-finding.txt) |
| `04-git` | `gs`, `gap`, `gcm`, `gca`, `gcf`, `grc`, `gpf`, `lg` | [GIF](04-git.gif) | [text](04-git.txt) |
| `05-editing` | vi keys, Ctrl-X Ctrl-E, command corrections | [GIF](05-editing.gif) | [text](05-editing.txt) |
| `06-chezmoi` | changing a setting: `chezmoi edit`/`apply`/`re-add` | (local) | (local) |
| `07-rebase` | `gri` (rebase -i in place), `gro` (rebase --onto) | [GIF](07-rebase.gif) | [text](07-rebase.txt) |
| `08-vim` | what `~/.vimrc` gives any Vim: spelling, `Q`, smartcase, `,` leader | [GIF](08-vim.gif) | [text](08-vim.txt) |
| `09-neovim` | which-key, fzf-lua, LSP fixes (`]d`, `gra`), completion | [GIF](09-neovim.gif) | [text](09-neovim.txt) |
| `10-images` | `diagram`'s sources (shorthand, Mermaid, CSV), read back by `ocr` and `vision` | [GIF](10-images.gif) | [text](10-images.txt) |
| `11-moving` | in a document and back: `{` `}`, `]]` `[[`, `gO`, marks, ``` `` ```, Ctrl-O | [GIF](11-moving.gif) | [text](11-moving.txt) |
| `12-files` | files from the editor: `gf`, Ctrl-^, `:e` with Tab, `:w ++p`, `:vs`, `,b` | [GIF](12-files.gif) | [text](12-files.txt) |
| `13-replace` | `*` and `:%s//new/g` in a file; `,*`, `:grep`, `:cdo` across the project | [GIF](13-replace.gif) | [text](13-replace.txt) |
| `14-shell` | `!ip sort`, `:w !sh`, `:r !cmd`, `:!python3 %`, `:split \| terminal` | [GIF](14-shell.gif) | [text](14-shell.txt) |
| `15-objects` | PowerShell: `Get-Command`, `Get-Member`, `Where-Object`, `Sort-Object`, `Measure-Object` on objects, not text | [GIF](15-objects.gif) | [text](15-objects.txt) |

Lesson 06 shows your own machine, so its GIF and transcript stay local (`.gitignore`).

## Watching and rebuilding

    cd ~/Documents/dotfiles/showcases
    tape render -f            # all lessons (a few minutes); or: tape render 02-jumping
    open -a Firefox 02-jumping.gif   # Preview shows the frames, not the motion; or read 02-jumping.txt

Rebuild after changing an alias or tool, then `git diff *.txt` shows what changed on screen.
To render a branch's dotfiles rather than the main checkout's, set `DOTFILES_SOURCE` to its
`home/` folder.

The GIFs stay GIFs: a terminal compresses well in them (an MP4 of lesson 07 was barely smaller,
an animated WebP far larger), and GitHub shows a GIF from the repo inline, which it doesn't do
for video. The transcripts are the precise format anyway.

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
