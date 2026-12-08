# Roadmap

What is still open, by area. Done items move to [CHANGELOG.md](CHANGELOG.md); the commit log
holds the detail. Started December 2026, for a learning break between consultant assignments.

## Python

- Move advent-of-code to `pyproject.toml` + `uv.lock` + `.envrc`; its `.venv` points at a
  Python that no longer exists. (narrative-charts and synthetic_genealogy moved in Dec 2026.)
- The `pip install` habit (27 times in 2025–26): `pyadd`, `uv add` or `uv tool install`
  instead.

## Shell

- The modern swaps as habits: `fd` and `rg` stay unaliased (they take different flags), so the
  habit tips carry it.
- History hygiene: lead a command holding a secret with a space (`histignorespace`); aws-vault
  or SSO instead of exported keys.
- Try fish interactively; it is set up and matches zsh. What works there as-is: `&&`, `||`,
  `VAR=x cmd`, `export`, `$(…)`. What doesn't: the ~600 inline `for`/`while`/`if`/`[[ ]]`
  one-liners and `${x/a/b}` expansions; run those as `bash -c '…'` or scripts until fish's
  `for … end` and `string replace` feel natural. Habit tips in fish too.
- A prompt and completions that work the same in zsh and fish.
- Themes: follow macOS light/dark with the two looks. Unchecked in a running kitty: whether the
  font changes on reload rather than in new windows.
- tmux: tmux-resurrect only if sessions are kept long. Plugins without tpm (which clones
  whatever is current): pin any in `.chezmoiexternal.toml`.
- To verify: Ctrl+Insert and PgUp with a real keypress (checked only by running the bindings'
  commands); notify, pomo and the tmux follow-ups from a Pi over ssh (tried in a scratch tmux 3.8
  server only); musicfeed on the Pis (no token, so it should show nothing).

## Shell craft

Knowing the shell rather than only speeding it up: small tools joined by pipes, text in and
text out, habits that work on any bare machine reached with `sshv`, and a steady routine for
turning repeated typing into helpers. The idioms are written up in
[cheatsheets/shell-idioms.md](cheatsheets/shell-idioms.md).

- The helper ladder: a one-liner typed again → an alias in `~/.config/shell/aliases` (only for
  plain abbreviations) → a POSIX `sh` script in `~/.local/bin`, checked with shellcheck (it
  works from zsh, bash and fish, and over a pipe) → its own repo once it grows options or tests.
  Shell functions only for what must change the current shell (`cd`, environment), as `pyadd`
  does. Each helper does one thing, reads stdin or file arguments, writes plain text to stdout
  and errors to stderr, and exits non-zero on failure.
- Monthly review: mine atuin (`atuin stats`, `atuin search`) and `habits` for the most-retyped
  commands and climb one rung for one or two of them; delete helpers no longer used.
- First candidate: the image-conversion loops (`for i in …; do convert …`, 100+ in history)
  become a script in the repo whose images they convert.
- Activity: nudges (breaks, the dog) misfire on the feeds alone. Give the nudging sessions one
  shared plain-text activity log: stretches and breaks, music, and what sessions have already
  suggested and when, so a nudge isn't repeated across threads. Its home is angeltech, which
  owns the nudging; here only the feeds it reads (`timefeed` is the first). Also open: `glasses`
  ticks from zsh's precmd outside tmux, so a shell an app or agent drives counts as activity.
- Demos for UX work in other tools' repos (first: vphase, tapes in its `demo/`, with
  `Require vphase` instead of the dotsandbox block): render after each change and read
  `git diff demo/*.txt` as the UX review; later the transcripts can double as golden-file tests.
  Keystrokes on screen, if wanted: Betamax (`Caption`, `Set KeyboardOverlay`), the asciinema
  web player with `cast rec -k`, KeyCastr for screen recordings. Move the lesson GIFs to
  git-lfs if they grow.
- jj (Jujutsu): learn it in a throwaway clone (`jj git init --colocate`); later maybe a lesson
  and git→jj lines in the habits list.
- Base tools first, modern swaps second: `grep`, `sed`, `awk`, `find`, `xargs`, `sort`,
  `uniq`, `cut`, `tr`, `comm`, `join`, `paste`, `tee`; their POSIX pages, and which flags are
  GNU-only. Check now and then that the work still gets done on a Pi without the Mac's extras.
- Reading: Kernighan & Pike, *The Unix Programming Environment*; Robbins & Beebe, *Classic
  Shell Scripting*; Raymond, *The Art of Unix Programming* (the philosophy chapters); Greg's
  Wiki (BashFAQ, BashPitfalls) for the traps.

## Editors

- More Neovim lessons for what the config gives (fzf-lua pickers, gitsigns, completion, the LSP
  keys `K`, `grn`, `gra`, `grr`, `[d`/`]d`), with habit tips where a keystroke leaves a trace.
- VS Code: settings and an extension list kept here (`code_settings.json`,
  `code_extensions.txt`), pruned of what is disabled; Claude Code integration; vim keys.

## Machines and packages

- chezmoi on the long-lived Linux machines (Pis, datahink), so `.inputrc`, `.vimrc` and the
  shortcuts follow; macOS-only files are already left out there.
- Retire what is obsolete in `machines/` (Chocolatey, MSYS2, if Windows is no longer used).
- Uninstall Nix (installed, unused; needs sudo).

## Other AIs

To spare the Claude budget; approved Dec 2026, still to build. This repo is public, so anything
in it may go to any AI; work and client material stays out.

- One preferences file: `~/.gemini/GEMINI.md` importing or linking
  `~/.config/agents/ground-rules.md` (unverified whether Gemini CLI follows symlinks or `@`
  imports; it can also be told the file's name).
- Gemini CLI (a personal account's free tier) for questions, drafts and reviews; `llm` with
  `llm-gemini` as uv tools for pipes (`git diff | llm -m gemini-flash-latest "review"`). Free
  tiers may use what is sent to improve the provider's products.
- `ctx`: join chosen files into one Markdown text, a heading per path, with a rough token count
  on stderr; presets `ctx dotfiles` and `ctx lesson NAME`; `ctx … | pbcopy`.
- Mobile: Shortcuts fetching files from `raw.githubusercontent.com`, a `snippets/` folder of
  prompts with a picker Shortcut (or the Paste app), and Shortcuts as code with Cherri
  (`.cherri` sources in a `shortcuts/` folder; syntax unchecked).

## Amiga as code (large, later)

The SD cards and emulator setups (FS-UAE and the like) are too hard to manage by hand. Explore
describing them as code: which Kickstarts, Workbench installs, WHDLoad sets and settings go on
which card or emulator, built and checked from files in git rather than assembled by hand.

## README and recipes

- Credits and a licence (there is none yet).
- The 2016 text at the end of the README; the Ubuntu and Windows steps, untried there.
- Recipes next: the shell aliases (`~/.config/shell/aliases`, already plain and guarded), tmux
  copy mode (clipboard, Ctrl+Insert, PgUp), and the small scripts in `~/.local/bin` (`notify`,
  `pomo`, `glasses`), which stand alone already.
