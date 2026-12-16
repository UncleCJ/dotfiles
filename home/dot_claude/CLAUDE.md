@~/.config/agents/ground-rules.md

# This setup, for Claude Code

The ground rules above are the portable part (in the dotfiles repository:
`home/dot_config/agents/ground-rules.md`; read it from there where this import isn't loaded,
as in a cloud session). Below: what is specific to Claude Code on my machines. A project's
CLAUDE.md adds its specifics and wins where they differ.

## What I just did

- atuin keeps my shell history with folder and time, so what I did in a project during the
  session (moved into your worktree, opened a GIF, ran the tests) is there. Read it filtered to
  the project's folder (worktrees included); other folders' commands are private to them:
  `atuin search --after "1 hour ago" --format "{time} {directory}\t{command}" | grep -F PATH`
- Where a project's `.claude/settings.json` runs these UserPromptSubmit hooks (~/.local/bin),
  their output arrives with each prompt, as peripheral vision: glance, and mention it only when
  it bears on the task.
  - `termfeed`: my shell commands since the last prompt, from every folder.
  - `musicfeed`: what I played on Spotify (runs of tracks, quiet gaps, what plays now), a sign
    of mood, focus and breaks.
  - `timefeed`: the time, my previous prompt's time and how long the working stretch has run
    (prompts and terminal keypresses, no 15-minute pause). When it says a break may be due,
    suggest one briefly; it says so once per stretch.

## Tools here

- Long Markdown documents: `grepsection PATTERN FILE` prints the matching sections.
- History: `git brief SHA` (message and stat), `git weeks`, `git msglint`, and `git replan` for
  rewording or squashing a branch from a plan file without interactive rebase (recipes/git).
- Other documents (PDF, Word, RTF, EPUB, HTML): `tomd FILE > x.md` turns them into Markdown
  with headings, so `grepsection` can read them by section. PDFs lose images and tables.
- Images, read as text instead of viewed (macOS only: on-device Vision, ~0.3 s): `ocr IMAGE`
  for the text in a screenshot, GIF frame or scan; `vision IMAGE` for its layout: boxes, shapes,
  barcodes, tables, labels (`vision --help`; boxes overlay `ocr --json`'s). View an image only for
  colour, or when the geometry isn't enough (which box an arrow joins). Leave screen capture
  alone (`screencapture` asks for recording permission). Projects with their own OCR stage
  keep it.
- Diagrams and plots: `diagram SOURCE` (Mermaid, Graphviz or `A -> B` text, CSV columns,
  a matplotlib script, or a Markdown file's ```mermaid blocks) writes a PNG beside it and
  prints its path; `-o x.svg` for another format. Prefer Mermaid in Markdown: GitHub and
  GitLab render it.
- The default Python environment (`python`, `jupyter lab` outside projects) is the uv project
  in `~/Documents/dotfiles/python`, built in `~/.local/share/python-default`; change it with
  `pyadd` / `pyrm` / `pyup`.

## This Mac

- Apple silicon without Rosetta: Intel-only binaries fail ("Bad CPU type").
- GNU sed comes first on PATH: `sed -i 's/a/b/' f`, not `sed -i '' ...`.
- zsh: a word starting with `=` expands (`echo ==` fails); avoid it in commands.
- If the desktop app's preview fails with `getcwd: Operation not permitted`, it lacks macOS access
  to `~/Documents` (granted Dec 2026); run the server from the shell meanwhile.
- Home internet is 4G and drops at times: retry a network failure before concluding a service
  is down.
- Homebrew downloads are throttled (2 at once, 2 MB/s); `brew upgrade` takes a while.
- Ask before changing shell rc files, Homebrew packages or anything outside the project.
