# dotfiles

Managed by chezmoi with its source root in `home/` (`.chezmoiroot`). The ground rules for any
agent are `home/dot_config/agents/ground-rules.md`; `home/dot_claude/CLAUDE.md` imports them and
adds the owner's setup. Where those aren't loaded (a cloud session), read both first.

- The commit log is this repo's log of findings: `git log -i --grep TERM` before touching a
  tool or setting (`--grep kitty`, `--grep amiga`), `git log -S TERM` for when a line came in.
- Plans: `ROADMAP.md`; what was done, by part: `CHANGELOG.md` (a done item moves there, as a
  note under the part it changes). The lessons: `showcases/README.md`. Parts others can take one
  at a time: `recipes/`.
- Render lessons against this checkout, not the main one:
  `DOTFILES_SOURCE=$PWD/../home tape render NAME` from `showcases/`.
- Portable and shareable: the repo aims at macOS, Linux and Windows (WSL) and at use by others.
  What only works on macOS, or only makes sense for the owner, is gated in `home/.chezmoiignore`
  (by `.chezmoi.os`, and by the `personal` answer `chezmoi init` asks for); a script says its
  platform in its header and degrades with a `command -v` guard where it can. Port nothing
  unasked; when something is Mac-only, say so in one line.
- Applying to the real home (`chezmoi apply`) changes this Mac: ask first.
