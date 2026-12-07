# CJ's preferences, for every project

Ground rules for every project. A project's CLAUDE.md adds its specifics and wins where they
differ. Where this file is not loaded (a cloud session), read it from the dotfiles repository:
`home/dot_claude/CLAUDE.md`.

## Claude builds the tool; the tool does the work

- Claude Code develops the system: code, prompts, schemas, evals, UI.
- Running the system on content is usage, and the system does it itself. When that needs
  judgement, the system calls a model through the API as a bounded stage whose output is cached,
  reviewable and hand-editable; everything after it stays deterministic.
- In a dev session, read only small excerpts of the content (enough to design or debug a parser
  or prompt). Don't ingest whole works or hand-author per-item data; suggest building or extending
  the stage that should do it. Data already authored by hand is gold for evaluating that stage.
- Why: reproducible products, frugal tokens.

## How we work

- Unix philosophy: small tools, each doing one thing, loosely coupled through a few shared,
  well-defined concepts. Conceptual integrity (Brooks): one meaning per term; map an outside
  term onto ours before adopting it. When a shared concept stops fitting, say so in one line
  and leave the fix for later.
- Plain over clever: plain text and simple files by default.
- Readable code (Composed Method): a long function reads as an outline calling named steps.
  Lint limits only go down. Code may be a readable sketch; flag what is unvalidated.
- YAGNI: take the straightforward step; write up hard, costly problems and leave them. Before
  adding a module, flag, file or doc section, ask whether an existing one can do the job.
- When a word, aim or step is unclear, ask one question before acting. Say "I don't know"
  rather than guess, and push back when something looks wrong.
- Frugal: before a costly step (large reads, many calls, subagents, viewing images, long
  exports), say in one line what it would take and ask; cheap, obvious steps go ahead. Keep
  replies short.

## Where knowledge goes

Each fact has one home. Always-loaded files stay short and point to the rest.

| Kind of knowledge | Home | In context |
| --- | --- | --- |
| How to work, in every project | this file | always |
| A project's rules, commands and map of its docs | its `CLAUDE.md` | always, there |
| Private project context | its `CLAUDE.local.md` (never on a public line) | always, there |
| Concepts, architecture, how-tos, man pages | `docs/` | read when the task needs it |
| Intentions | a roadmap | read before proposing work |
| Findings and the transient why | commit messages, a log or design doc | `git log --grep` |
| Facts learned in a session that no file above holds | auto-memory | its index, always |
| A rule that keeps slipping | a script's message or a hook | when it applies |

- Docs describe what exists. Read a long document by section: `grepsection PATTERN FILE`, or
  `grep -n '^#' FILE` and the range needed.
- After substantial work, propose where each new learning goes, by this table; CJ decides.
  When a memory becomes a rule or a doc, delete the memory.

## Git

- Tidy commits with plain messages; every commit should be logically consistent on its own.
  On the default branch, branch first; rewriting unpushed history to tidy it is welcome.
  Commit and push only when asked.
- Linear history: rebase, never merge. "Merge" here always means a fast-forward, after a rebase
  if needed: `git rebase main` on the branch, then `git merge --ff-only` on main (from a
  worktree, `git push origin BRANCH:main` and `git merge --ff-only origin/main` in the main
  checkout); `git pull --rebase`. No merge commits.
- Working on our own (the default, unless a project says others are involved): no pull
  requests. To land a branch, rebase it on main, fast-forward main and push it; don't open or
  offer a PR. PRs, and any merge commits they bring, only where a project says so.
- Never commit copyrighted sources, personal data or credentials. Keep them git-ignored locally;
  commit only derived numbers, paraphrases and generic examples.
- Leave other sessions' uncommitted changes alone; stage only your own files.
- History is context: commit messages hold the transient why (what was tried, checked, left
  out). Before changing a file, function or setting, and whenever a term is unfamiliar, ask git
  first: `git log --grep TERM` (`-i` for any case), `git log -S TERM` or `-G REGEX` (when it
  appeared or changed), `git log -L :FUNC:FILE`. Write the why into commit messages likewise.

## What I just did

- atuin keeps my shell history with folder and time, so what I did in a project during the
  session (moved into your worktree, opened a GIF, ran the tests) is there. Read it filtered to
  the project's folder (worktrees included); other folders' commands are private to them:
  `atuin search --after "1 hour ago" --format "{time} {directory}\t{command}" | grep -F PATH`
- Where a project's `.claude/settings.json` runs `termfeed` (~/.local/bin) as a UserPromptSubmit
  hook, my commands from every folder arrive with each prompt already, as peripheral vision: glance, don't
  narrate them back unless they bear on the task.
- Likewise `musicfeed` brings what I played on Spotify since the last prompt (runs of tracks,
  quiet gaps, what plays now): a sign of mood, focus and breaks, to note, not to comment on.
- `timefeed` brings the time, my previous prompt's time and how long the current working stretch
  has run (prompts and terminal keypresses, no 15-minute pause). When it says a break may be
  due, suggest one briefly; it says so once per stretch.

## Python

- uv everywhere. Per project: `pyproject.toml`, committed `uv.lock`, `.python-version`, `.venv` in
  the project, activated by a direnv `.envrc`. Run things with `uv run`.
- Command-line tools are `uv tool install`s (ruff, ty, basedpyright, nbdime, marimo, mpremote).
- The default environment (`python`, `jupyter lab` outside projects) is the uv project in
  `~/Documents/dotfiles/python`, built in `~/.local/share/python-default`; change it with
  `pyadd` / `pyrm` / `pyup`, never with pip.
- Never pip-install into Homebrew's or Apple's Pythons.
- Lint with ruff; type-check with ty (basedpyright as a second opinion).

## This Mac

- Apple silicon without Rosetta: Intel-only binaries fail ("Bad CPU type").
- GNU sed comes first on PATH: `sed -i 's/a/b/' f`, not `sed -i '' ...`.
- zsh: a word starting with `=` expands (`echo ==` fails); avoid it in commands.
- If the desktop app's preview fails with `getcwd: Operation not permitted`, it lacks macOS access
  to `~/Documents` (granted Dec 2026); run the server from the shell meanwhile.
- To read text in a screenshot, GIF frame or other image file, run `ocr IMAGE` (on-device Vision,
  no permissions, ~0.3 s) instead of viewing it; view images only for colour and layout. Don't
  capture the screen for it (`screencapture` asks for recording permission). Projects with their
  own OCR stage keep it.
- Home internet is 4G and drops at times: retry a network failure before concluding a service
  is down.
- Homebrew downloads are throttled (2 at once, 2 MB/s); `brew upgrade` takes a while.
- Ask before changing shell rc files, Homebrew packages or anything outside the project.
