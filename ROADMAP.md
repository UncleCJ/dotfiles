# Roadmap

Where these dotfiles are heading, in order. Done items move out of here and into the README
(or just into the files). Started December 2026; the bulk is planned for a learning break between
consultant assignments.

## 1. Python (mostly done)

- Done: uv-managed Pythons (3.12–3.15, 3.14 default), `uv tool` for CLIs (ruff, ty,
  basedpyright, nbdime, marimo, mpremote, esptool), the default environment in `python/`.
- Done: the old `~/.python3.*-venv` folders are gone; how-to in `python/README.md`.
- Left: move project repos to `pyproject.toml` + `uv.lock` + `.envrc` (narrative-charts,
  synthetic_genealogy, advent-of-code, whose `.venv` points at a Python that no longer exists).

## 2. A dotfiles manager

Today the files here are copies with `_` prefixes, used by nothing. Pick one way to apply them:

- **chezmoi** (leaning this way): one command on a new machine, per-machine templates
  (Mac, Raspberry Pi, Windows all appear here), secrets from the keychain instead of in files.
- **GNU stow**: plain symlinks, simplest, but no per-machine differences or secrets.

Then rename the files to the manager's layout and make the live `~/.zshrc` etc. come from here.

Started (Dec 2026): chezmoi, with this repo as its source (`~/.config/chezmoi/chezmoi.toml`:
`sourceDir`) and managed files under `home/` (`.chezmoiroot`). In so far: `.vimrc`, `.inputrc`,
`.tmux.conf` and `.gitconfig`, taken from the live files. `.gitconfig` includes an untracked
`~/.gitconfig.local` for `[user]` name and email; a new machine needs that file written by hand
(or later by a chezmoi template). Also in: `.zshrc`, `.zprofile`, `.bashrc`, `.bash_profile`,
`~/.config/shell/aliases` (shared by zsh and bash) and Homebrew's `curlrc`; machine-specific or
private shell settings go in untracked `~/.zshrc.local` / `~/.bashrc.local`.

## 3. Shell

Guided by a review of ~10,600 zsh history entries (2023–2026), ranked by time saved:

1. **History search**: atuin (or fzf's Ctrl-R). `history | grep` was typed 88 times, and long
   one-liners (image loops, xmllint, aws logs queries) are retyped with small edits. atuin also
   shares one history between zsh and fish. Done (Dec 2026): atuin on Ctrl-R, zsh history
   imported, local only, secret filters on (`~/.config/atuin/config.toml`).
2. **ssh/mosh**: Host aliases in `~/.ssh/config` for the Pis and LAN machines (511 ssh, 70 mosh),
   and a `mosh` wrapper for the `LC_ALL=… mosh --server=…` incantation (26 times). Done: a
   public `~/.ssh/config` (keychain, ControlMaster) that includes private host aliases from
   untracked `~/.ssh/config.d/`, and `moshs` for the incantation. `sshv HOST` starts the
   remote login shell in vi mode (like `~/.inputrc`) without leaving files there.
3. **git**: abbreviations `gs`, `gc`, `gcm`, `gcf` (`--fixup`, 47), `gca` (`--amend --no-edit`),
   `grc` (`rebase --continue`, 37), `gpf` (`push --force-with-lease`, replacing 47 `--force`),
   `gap` (`add -p`); lazygit for the add/fixup/rebase routine. Done: these as aliases in
   `~/.config/shell/aliases` (with `bu` = brew upgrade), and lazygit as `lg`.
4. **Jumping**: zoxide for the ~900 `cd`s (`cd ..` 129, `cd X && ls` 238); `..`/`...`. Done.
5. **Modern swaps**: `fd` (find, 263), `rg` (grep, 854), `bat` (less), `eza` + `ll` (ls),
   `tldr`, `gh repo clone`; `sudoedit` instead of `sudo vim`. Done (Dec 2026): fd, rg, bat, eza,
   tldr (tlrc) installed; `ll`/`la`/`l` use eza where present; `EDITOR=vim` for sudoedit and git.
   Left: the habit (grep/find stay unaliased, since rg/fd take different flags).

Then:

- One abbreviation list generating both zsh aliases and fish `abbr`s. Done (Dec 2026):
  `~/.config/shell/aliases` holds plain `alias name='…'` lines for zsh and bash, and
  `~/.config/fish/aliases.fish` turns them into `abbr`s at fish startup.
- Done (Dec 2026): the live `~/.zshrc`/`~/.bashrc`/`~/.zprofile` merged with the old `_zshrc`/
  `_bashrc`/`_bash_aliases` and managed by chezmoi; pyenv, `TFENV_ARCH`, `~/opt`, `COLUMNS=120`,
  the oh-my-zsh template comments and its git plugin are gone (oh-my-zsh stays for the theme and
  defaults).
- History hygiene: credentials were scrubbed (Dec 2026); keep them out with `histignorespace`
  (lead with a space) and aws-vault/SSO instead of exported keys. Done: `SAVEHIST=50000`
  (`HISTSIZE=60000`) in the live `~/.zshrc`, so zsh no longer trims and rewrites the file.
- Try fish interactively. Ready (Dec 2026): `~/.config/fish/config.fish` matches `~/.zshrc`
  (PATH, Python env and `py*` functions, atuin, zoxide, vi keys, ssh-agent; fisher from
  Homebrew); the 2023 `_config_fish`/`_config_omf` are gone. zsh stays the login shell; start
  `fish` from it to try. What works there as-is: `&&`, `||`, `VAR=x cmd`, `export`, `$(…)`.
  What doesn't: the ~600 inline `for`/`while`/`if`/`[[ ]]`
  one-liners and `${x/a/b}` expansions; run those as `bash -c '…'` or scripts until fish's
  `for … end` and `string replace` feel natural. (`~/.local/share/fish` and `~/.config/fish`
  were owned by root; fixed Dec 2026.)
- Prompt and completions that work the same in zsh and fish.
- Done (Dec 2026): Ctrl-X Ctrl-E (and `v` in vi normal mode) opens the command line in
  `$EDITOR` in zsh, bash and fish; zsh `correct` offers fixes for mistyped commands; Vim/Neovim
  check spelling (English and Swedish) in commit messages, Markdown and text.
- `pip install` habit (27 times in 2025–26): use `pyadd`, `uv add` or `uv tool install` instead.
- Done (Dec 2026): kitty instead of Apple Terminal, for a plain-text config, OSC 52 clipboard
  over ssh, desktop notifications (OSC 99) and the same look in demos. `~/.config/kitty/` is
  managed by chezmoi; `amiga.conf` carries Terminal's "Amiga dark" profile (Topaz a500, now at 24 pt so its pixels stay whole,
  Workbench blue, Terminal's ANSI colours) plus an orange AmigaDOS cursor, and tmux's status
  bar matches it.
- Done (Dec 2026): themes. `theme office` switches kitty and tmux together to a generic light
  look (Fira Code Retina at 17.5 pt, off-white paper, Fluent greys, Office orange for the cursor
  and the current window, ANSI colours darkened to read as text, powerline arrows in tmux's
  status line); `theme amiga` (the default) back. The choice is a one-line `theme.conf` per
  program, outside the repo. kitty starts in fullscreen. Unchecked in a running kitty: whether the font changes on reload
  rather than in new windows. Left: following macOS light/dark with the two looks.
- tmux. Done (Dec 2026): settings for Neovim (`escape-time`, `focus-events`), the clipboard
  (OSC 52 plus `pbcopy` where there is one), mouse, a 50000-line history, windows from 1 without
  gaps, splits in the current folder, `prefix h/j/k/l` between panes, `prefix r` to reload.
  Copy mode on tmux's defaults (Space, Enter, `prefix ]`) plus Vim's v/y and Ctrl+Insert; PgUp
  at a shell prompt scrolls back. kitty's Shift+Insert pastes the clipboard. Untested with a
  real keypress: Ctrl+Insert and PgUp (checked by running the binding's commands).
  `notify TITLE [MESSAGE]` is the one place notifications go: kitty's own (OSC 99, written to
  the tmux client's terminal, so it works from the status line and over ssh), else `osascript`.
  `pomo start|break|stop` is a pomodoro timer with its countdown in the status line and a
  notification at each end; glasses notifies through `notify` too. Untested: notify and pomo
  from a Pi over ssh.
- tmux follow-ups. Done (Dec 2026), tried in a scratch tmux 3.8 server, not yet on the Pis:
  - More `notify` callers. zsh notifies when a command of 30 s or more finishes (not after
    Ctrl-C) in a pane that isn't on screen; in the pane on screen, or outside tmux, it passes
    `notify -u`, which kitty shows only while its window lacks the focus (elsewhere `-u` stays
    quiet). tmux notifies on a bell in a window (`-u` for the one on screen), and `prefix S`
    watches the window for 30 s of quiet and notifies once. `NOTIFY_NTFY=https://ntfy.sh/TOPIC`,
    exported in `~/.zshrc.local`, also posts every notification without `-u` there, for the
    phone (a tmux server started before setting it needs `tmux setenv -g`).
  - Status colour by the hour: the Amiga look by day, Workbench blue from 20:00, a Guru
    Meditation black and red from 23:00 to 06:00. The host's name sits on the left on a colour
    picked by a hash of the hostname (one of 12, so two hosts can still clash). F12 turns this
    tmux's keys off for a nested one (grey bar, `OFF`) and back on.
  - Popups: `prefix g` lazygit in the pane's folder (replacing 3.8's `move` key table),
    `prefix f` runs `tmux-z`, a zoxide + fzf picker that switches to the session started in that
    folder or makes one (replacing find-window). Colours by the hour and popups need tmux 3.2;
    older tmux keeps the daytime look and no popups.
  - Left: tmux-resurrect only if sessions are kept long (light/dark: see looks above).
  - Plugins: no tpm (it clones whatever is current); pin any in `.chezmoiexternal.toml`.

## 4. Shell craft

Section 3 makes the shell faster; this one is about knowing it: the plain Unix way (small tools
joined by pipes, text in and text out), habits that work on any bare machine reached with
`sshv`, and a steady routine for turning repeated typing into helpers without ending up
dependent on one heavily customized shell.

- Written up (Dec 2026): [cheatsheets/shell-idioms.md](cheatsheets/shell-idioms.md), idioms
  and pitfalls drawn from the history review, with the one-liner-to-script step below.
- The helper ladder: a one-liner typed again → an alias in `~/.config/shell/aliases` (only for
  plain abbreviations) → a POSIX `sh` script in `~/.local/bin`, checked with shellcheck (it
  works from zsh, bash and fish, and over a pipe) → its own repo once it grows options or tests.
  Shell functions only for what must change the current shell (`cd`, environment), as `pyadd`
  does. Each helper does one thing, reads stdin or file arguments, writes plain text to stdout
  and errors to stderr, and exits non-zero on failure.
- Monthly review: mine atuin (`atuin stats`, `atuin search`) for the most-retyped commands and
  climb one rung for one or two of them; delete helpers no longer used.
- Terminal glasses (Dec 2026): `glasses` nudges once a stretch of terminal work passes 5
  minutes (tmux status line, or the zsh prompt outside tmux, plus one notification);
  `glasses on` acknowledges until the next 15-minute break. Untested on the Mac.
  `glasses snooze [MIN]` hushes it (an hour by default); past 10 minutes with nothing playing
  (`musicfeed --tmux` empty) it also shows MUSIC?, in the status line only. Outside tmux that
  check runs musicfeed at each prompt; watch whether the delay shows.
- Activity, to do: nudges (breaks, the dog) misfire on termfeed and glasses alone. Give the
  nudging sessions one shared plain-text activity log: stretches and breaks (from glasses),
  music, and what Claude sessions have already suggested and when, so a nudge isn't repeated
  across threads and stays quiet unless something new warrants it. Its home is angeltech,
  which owns the nudging; here only the feeds it reads.
  First feed done (Dec 2026): `timefeed`, a prompt hook giving the time, the previous prompt
  and the working stretch (from prompts and the glasses state), with a "break may be due" past
  90 minutes. Still open: the shared log of what sessions already suggested.
- Listening (Dec 2026): `musicfeed`, a UserPromptSubmit hook like `termfeed`, prints what played
  on Spotify since the session's last prompt (time spans, playlist, artists, gaps of 5 minutes
  or more, what plays now), from the personal developer app's token in `~/.config/spotify`;
  `musicfeed --tmux` puts the current track in the status line, cached for 30 s. Tried live on
  the Mac; untested on the Pis, which have no token (so it should show nothing).
- Markdown sections (Dec 2026): `grepsection PATTERN [FILE...]` prints the sections whose
  heading matches, case-insensitively, subsections included; for reading docs a part at a time.
- Text from images (Dec 2026): `ocr IMAGE...` prints the text Apple's Vision reads in an image,
  offline, so agents read screenshots and showcase frames as text instead of viewing them
  (fewer tokens). Compiled on first use and cached in `~/.cache/ocr`.
- What is in images (Dec 2026): `look IMAGE...`, a sibling of `ocr` on the same Vision
  framework: text, rectangles, shapes (lines, triangles, quads, polygons), barcodes, scene labels,
  faces, people, animals, salient regions, horizon, and paragraphs and tables (macOS 26). One
  line per finding or `--json`, boxes as in `ocr --json`. A compact summary to hand an agent
  instead of the image; geometry, not meaning (which box an arrow joins is still the agent's
  part). Tried on the Mac with a drawn diagram and a QR code; box and arrow touching merge into
  one outline. Cached in `~/.cache/look`; a fresh build's first run takes about 50 s.
- QR codes (Dec 2026): `qr TEXT` prints a QR code in the terminal, `qr -o FILE.png TEXT` writes
  one to print (a uv script with segno, pure Python: no Homebrew package). Tried on the Mac.
- Adoption (Dec 2026): `~/.config/shell/habits` lists old habits and their replacements. zsh
  prints a dimmed tip, once per shell, when an old one is typed; `habits [DAYS]` counts old
  against new in the history, for the monthly review. Left: tips in fish.
- First candidate: the image-conversion loops (`for i in …; do convert …`, 100+ in history)
  become a script in the repo whose images they convert. Done: `greporecho` (files not
  matching a pattern) turned out to be `grep -L`; `grepnot` = `grep -LE` is the alias.
- Terminal demos. Done (Dec 2026): `tape` (scripted, VHS: the `.tape` is the source, and a GIF
  and a text transcript are built from it) and `cast` (live, asciinema + agg; `cast txt` for
  text), both able to start inside `dotsandbox` (a temporary home with only these dotfiles
  applied). The transcripts diff in git and can be read without the video, so a program's
  output can be reviewed change by change, and pasted into a chat with an AI to discuss terminal
  experience in plain text. The older recorders (ttygif, terminalizer, npm asciicast2gif and its
  phantomjs) are gone from the Brewfile and uninstalled. Lessons on using these dotfiles live in
  `showcases/` (see its README), rendered on the Mac in Dec 2026, since in kitty's Office look. The GIFs
  are committed in plain git (a few MB); re-render them only when a lesson changes, and move
  them to git-lfs if that grows.
- Demos for UX work in other tools' repos (first: vphase, tapes in its `demo/`, with
  `Require vphase` instead of the dotsandbox block): render after each change and read
  `git diff demo/*.txt` as the UX review; later the transcripts can double as golden-file tests.
  Keystrokes on screen, if wanted: Betamax (VHS-compatible, has `Caption` and
  `Set KeyboardOverlay`), the asciinema web player with `cast rec -k`, KeyCastr for screen
  recordings.
- jj (Jujutsu): learn it in a throwaway clone outside these dotfiles
  (`jj git init --colocate`); later maybe a lesson and git→jj lines in the habits list.
- Base tools first, modern swaps second: `grep`, `sed`, `awk`, `find`, `xargs`, `sort`,
  `uniq`, `cut`, `tr`, `comm`, `join`, `paste`, `tee`; read their POSIX pages and know which
  flags are GNU-only (this Mac has GNU sed first on PATH; the Pis have GNU, other boxes busybox).
  Check now and then that the work still gets done on a Pi without the Mac's extras.
- Reading: Kernighan & Pike, *The Unix Programming Environment*; Robbins & Beebe, *Classic
  Shell Scripting*; Raymond, *The Art of Unix Programming* (the philosophy chapters); Greg's
  Wiki (BashFAQ, BashPitfalls) for the traps.

## 5. Editors

- Vim/Neovim: decided Dec 2026 to move to Neovim after all. Done: `~/.vimrc` is a small,
  plugin-free file for any Vim on any machine (leader `,`, text layout, the default colours,
  which follow the terminal's look);
  `~/.config/nvim/init.lua` sources it and adds lazy.nvim (versions pinned in
  `lazy-lock.json`) with which-key, fzf-lua, tree-sitter, gitsigns and blink.cmp, plus the
  built-in LSP client with ruff and basedpyright. `EDITOR` is nvim where installed.
- Learning the editor setup: lessons in `showcases/` for what the configs give (leader `,` maps,
  which-key, fzf-lua pickers, gitsigns, completion, the LSP keys `K`, `grn`, `gra`, `grr`,
  `[d`/`]d`), one habit each like the shell lessons, with habit tips where a keystroke leaves a
  trace. Neovim lessons need its plugins fetched inside `dotsandbox` first.
- VS Code: settings and an extension list kept here (`code_settings.json`,
  `code_extensions.txt` exist), pruned of what is disabled; Claude Code integration; vim keys.

## 6. Machines and packages

- Homebrew: a `Brewfile` (`brew bundle`) instead of `brew.txt` (277 install/upgrade commands in
  history); download throttling settings; drop tools no longer used (hyperkit, kubectl@1.24,
  tfenv). Done (Dec 2026): `~/.Brewfile`, managed by chezmoi, lists formulae, casks, taps, uv
  tools, go, npm and krew; a new Mac runs `brew bundle --global`. After installing or removing
  something: `brew bundle dump --global --force --no-vscode && chezmoi re-add ~/.Brewfile`.
  `brew.txt` is gone. Removed as unused: Homebrew's Python stack (python@3.12, ipython,
  jupyterlab, …; uv covers it), openssl@1.1, tfenv, mise, cf-cli and batect with their taps.
  Homebrew now requires non-official taps to be trusted: the unused armmbed, hashicorp and
  ttrftech taps are gone, and `osx-cross/avr` (avr-gcc@9, avr-binutils) is trusted in
  `~/.homebrew/trust.json`, managed by chezmoi. Trust a new tap with `brew trust USER/TAP`, then
  `chezmoi re-add ~/.homebrew/trust.json`.
  Left: Nix (installed, unused; uninstall needs sudo). Also done: the dead local `homebrew-python2` tap is untapped; `python@3.11` is gone with
  its dead `python-*` packages and old pip installs; stale pip leftovers in Homebrew's other
  Pythons are cleaned too (what remains there belongs to Homebrew formulae).
- Remote work: mosh, a tidy `~/.ssh/config` (done, see section 3).
- chezmoi on the long-lived Linux machines (Pis, datahink): apply this repo there too, with
  Mac-only files skipped (`.chezmoiignore` by OS), so `.inputrc`, `.vimrc` and the shortcuts
  follow.
- Per-machine package lists live in `machines/` (pi0, pi4 so far); retire what is obsolete
  (chocolatey, msys2 if Windows is no longer used).

## 7. Claude Code and other AIs

- Done (Dec 2026): `~/.claude/CLAUDE.md` (cross-project preferences) is managed by chezmoi. Edit it
  with `chezmoi edit ~/.claude/CLAUDE.md`, or edit the live file and `chezmoi re-add`.
- Done (Dec 2026): the CLAUDE files across projects follow one routing table ("Where knowledge
  goes"), checked against Augmented Coding Patterns; write-up in
  [recipes/agents](recipes/agents/README.md). The portable part is
  `~/.config/agents/ground-rules.md` (no person, tool or OS; pasteable into any AI chat);
  `~/.claude/CLAUDE.md` imports it and adds this setup.
- Other AIs, to spare the Claude budget; approved (Dec 2026), still to build. This repo is
  public, so anything in it may go to any AI; work and client material stays out.
  - One preferences file: `~/.gemini/GEMINI.md` importing or linking
    `~/.config/agents/ground-rules.md` (unverified whether Gemini CLI follows symlinks or
    `@` imports; it can also be told the file's name).
  - Gemini CLI (a personal account's free tier) for questions, drafts and reviews; `llm` with
    `llm-gemini` as uv tools for pipes (`git diff | llm -m gemini-flash-latest "review"`).
    Free tiers may use what is sent to improve the provider's products.
  - `ctx`: join chosen files into one Markdown text, a heading per path, with a rough token
    count on stderr; presets `ctx dotfiles` and `ctx lesson NAME`; `ctx … | pbcopy`.
  - Mobile: Shortcuts fetching files from `raw.githubusercontent.com`, a `snippets/` folder of
    prompts with a picker Shortcut (or just the Paste app), and Shortcuts as code with Cherri
    (`.cherri` sources in a `shortcuts/` folder; syntax unchecked).

## 8. Amiga as code (large, later)

The SD cards and emulator setups (FS-UAE and the like) are too hard to manage by hand. Explore
describing them as code: which Kickstarts, Workbench installs, WHDLoad sets and settings go on
which card or emulator, built and checked from files in git rather than assembled by hand.

## 9. README (last)

Rewrite the 2016 README into a standard dotfiles README once the above stands:

- What this is, and a screenshot or two (prompt, vim, VS Code; the `showcases/` tour GIF).
- Install on a new machine: the one bootstrap command, plus what it needs first (Homebrew, git).
- Layout: what lives where, per machine.
- Tools: shell, editor, Python (uv), the dotfiles manager, with one-line "why"s.
- Daily use: changing a setting, adding a package (`pyadd`, `brew bundle`), syncing.
- Credits and license (choose one; there is none yet).

Started (Dec 2026): `recipes/`, parts others can take one at a time. A recipe is a real file
from `home/` that the full config includes (Git `[include]`, tmux `source-file`), with a page on
trying it once and keeping it; no copies to drift. In so far: Git shortcuts, Git linear history,
tmux panes, the vimrc. Candidates next: the shell aliases (`~/.config/shell/aliases`, already
plain and guarded), tmux copy mode (clipboard, Ctrl+Insert, PgUp) and the small scripts in
`~/.local/bin` (`notify`, `pomo`, `glasses`), which stand alone already. Left in the README: the
2016 text at the end, and the Ubuntu and Windows steps, untried there.
