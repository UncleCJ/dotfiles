# CJ's dotfiles

Managed by chezmoi with its source root in `home/` (`.chezmoiroot`). `home/dot_claude/CLAUDE.md`
becomes `~/.claude/CLAUDE.md`, CJ's preferences for every project; where that file isn't loaded
(a cloud session), read it first.

- The commit log is this repo's log of findings: `git log -i --grep TERM` before touching a
  tool or setting (`--grep kitty`, `--grep amiga`), `git log -S TERM` for when a line came in.
- Plans and what is done: `ROADMAP.md`. The lessons: `showcases/README.md`.
- Render lessons against this checkout, not the main one:
  `DOTFILES_SOURCE=$PWD/../home tape render NAME` from `showcases/`.
- Each prompt carries what CJ typed in this repo's folders since the last one (`termfeed`, a
  hook in `.claude/settings.json`).
- Applying to the real home (`chezmoi apply`) changes this Mac: ask first.
