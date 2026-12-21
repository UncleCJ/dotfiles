# Roadmap

What is still open, by area. Done items move to [CHANGELOG.md](CHANGELOG.md); the commit log
holds the detail. Started December 2026, for a learning break between consultant assignments.

## Passwords (high up)

One password manager on the Mac, Windows, Linux and the iPhone, partitioned: work and leisure
apart, as separate browser profiles keep them now. Today the passwords sit in iCloud Keychain
(iPhone) and Firefox's own store. Candidates, to weigh against least technology:

- KeePassXC on the computers, KeePassium or Strongbox on the iPhone (iOS autofill): plain
  `.kdbx` files and no account, one database per partition, synced as files (iCloud Drive,
  Syncthing); KeePassXC-Browser pairs each browser profile with the database it may use.
  Two devices editing at once means a merge.
- Bitwarden: open source, one account, the partition as organisations or collections, smooth
  iOS autofill; a cloud service, or self-hosted (Vaultwarden), which is a service to feed.
- Apple Passwords: already in use, but on Windows only through iCloud for Windows and its
  Chromium extension (no Firefox extension, unverified), and nothing on Linux.

Also: passkeys, and moving the iCloud and Firefox entries over (both export CSV).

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
- tmux: a picker for live Claude Code panes across projects (prefix + C), each with project,
  conversation name and working or waiting; start from `tmux list-panes -a`, richer details from
  Claude hooks keyed by pane ID. It switches to a running session; `/resume` stays for saved
  ones.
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
- Modern Windows, learnt the same way: a cheat sheet beside shell-idioms (PowerShell's objects
  in the pipe against text, `Get-Command`, `Get-Help`, `Get-Member`, PSReadLine, providers and
  drives; winget and scoop; Terminal; WSL and the interop between the two) and showcase lessons
  for it, with habit tips where a POSIX reflex has a PowerShell form. Begun: `15-objects`,
  rendered on the Mac against Homebrew's `pwsh` (the formula; the cask is gone). The
  cross-platform core renders anywhere; open: whether VHS and `tape` run on Windows, for what
  only Windows shows (winget, scoop, the registry, Terminal, WSL interop).
- Reading: Kernighan & Pike, *The Unix Programming Environment*; Robbins & Beebe, *Classic
  Shell Scripting*; Raymond, *The Art of Unix Programming* (the philosophy chapters); Greg's
  Wiki (BashFAQ, BashPitfalls) for the traps.

## Editors

- More Neovim lessons for what the config gives (gitsigns, the LSP keys `K`, `grn`, `grr`),
  with habit tips where a keystroke leaves a trace.
- VS Code: settings and an extension list kept here (`code_settings.json`,
  `code_extensions.txt`), pruned of what is disabled; Claude Code integration; vim keys.

## Machines and packages

- chezmoi on the long-lived Linux machines (Pis, datahink), so `.inputrc`, `.vimrc` and the
  shortcuts follow; macOS-only files are already left out there.
- Uninstall Nix (installed, unused; needs sudo).

## Windows

Native Windows 11 set up from this repo, in the same selectable parts as macOS: each taste
(packages, settings, looks) is a part `chezmoi init` asks for, so the defaults suit someone
else too. Begun Dec 2026 on a fresh install; the steps in order:

1. Packages, in layers: winget for apps and OS-integrated software; scoop for CLI tools and
   git (rg, fd, fzf, bat, eza, zoxide, starship, jq, less), so every shell shares one PATH;
   MSYS2 from winget (scoop persists only its `home`, so `scoop update msys2` would drop the
   pacman packages and `/etc` edits) and its pacman for fish and GNU tools, updated with
   `pacman -Syu`; WSL when a full Linux is needed. Each a list in parts, like the Brewfile,
   from the draft script (Dec 2026) and `outdated/chocolatey.txt`,
   which then retires (its niche entries checked one by one with `winget search`). A debloat
   part, opt-in: the preinstalled apps removed by hand (Phone Link, Clipchamp, Bing, News,
   Solitaire, To Do, Feedback Hub, Quick Assist and others). Install for the whole machine
   where a package allows it (`winget --scope machine`, `scoop install --global`), per user
   only where not. Part names to be tuned; KiCad, Blender (for Blender MCP) and Fusion would
   share one. Installed by hand so far (Dec 19), for the lists: PowerShell 7 (7.7 ships only an
   MSIX, per user: machine-scope provisioning was denied even elevated), MSYS2, the VC++
   runtime (Neovim fails without it) from winget; scoop `--global` git, chezmoi, delta,
   neovim, atuin, tree-sitter and mingw (Neovim's parsers) beside the tools above; fish from
   pacman. Apps (Dec 20), machine-wide: VS Code, PowerToys, GIMP, KiCad, CurseForge, Chrome,
   Thunderbird, Element (Matrix); per user only (no machine installer): Discord, Spotify,
   Signal, T3 Code, Gemini (`Google.GeminiDesktop`), Antigravity, its IDE and CLI (the CLI's
   machine install wants an elevated session). The draft's IDs have moved: Signal is
   `OpenWhisperSystems.Signal`, FileZilla left winget (scoop `extras/filezilla`, global).
   Etcher left out for now.
2. Shells, what is left (the rest is in the changelog, Dec 19): tmux's PgUp binding asks
   `ps -o`, which MSYS2's ps lacks, so there PgUp enters copy mode even under atuin or fzf
   (full-screen programs still get it); its status line goes without the `~/.local/bin`
   scripts (pomo, glasses, musicfeed) and the bell hooks without `notify`. WSL's atuin history
   stays apart unless atuin sync is taken up (the database over `/mnt/c` would invite SQLite
   locking trouble). zsh and bash on Linux start an ssh-agent per shell ("Agent pid" at
   every start); one agent per session, with step 5's.
3. WSL, later parts. Containers: Podman (rootless, no daemon) or Docker Engine inside WSL
   (systemd is on), both in apt, rather than Docker Desktop (heavy, licensed for companies).
   Kubernetes after: kind (in apt, clusters as containers) before minikube. Editors: VS Code
   on Windows with its WSL extension (`code .` inside WSL runs its server there; SSH not
   needed); whether T3 Code can work inside WSL is unchecked. GUI apps stay Windows-native,
   WSLg only for Linux-only ones.
4. Windows settings as a script, each opt-in: Explorer shows file extensions (and hidden
   files?); scroll direction reversed, to match the Mac (wheel and touchpad); more as they
   come up.
5. Git from scoop with Git Credential Manager and the Explorer menu entries (`reg import`
   from the scoop app), as done by hand. ssh: no key yet for `cj`; one agent for every shell
   (Windows' OpenSSH agent service, with git's `core.sshCommand` pointing at its `ssh.exe`?),
   since `.bashrc` and `config.fish` now skip starting one in MSYS2.
6. Looks, as portable as they can be (the same part on macOS and Linux where possible): fonts
   (Fira Code, CM Unicode, Topaz, DejaVu Sans Mono; on Windows installed by hand for all
   users, Dec 19: Fira Code from scoop's `nerd-fonts` bucket, CM Unicode 0.7.0 OTF from
   SourceForge (OFL), Topaz and the other Amiga faces from `rewtnull/amigafonts` (GPL with
   font exception), whose "Topaz a500a1000a2000" is the face kitty's amiga look names,
   DejaVu Sans Mono 2.37 TTF from `dejavu-fonts/dejavu-fonts` on GitHub, as the Pis have it;
   scoop has it only as Nerd Fonts), the EurKEY layout (only a
   2023 macOS snapshot is in the repo), the wallpaper collection (too large for git: where it
   lives is open).
7. The Claude Code prompt hooks (`termfeed`, `timefeed`) are sh scripts and give nothing here.

## Other AIs

To spare the Claude budget; approved Dec 2026, still to build. This repo is public, so anything
in it may go to any AI; work and client material stays out.

- One preferences file: `~/.gemini/GEMINI.md` importing or linking
  `~/.config/agents/ground-rules.md` (unverified whether Gemini CLI follows symlinks or `@`
  imports; it can also be told the file's name).
- Gemini CLI (a personal account's free tier) for questions, drafts and reviews; `llm` with
  `llm-gemini` as uv tools for pipes (`git diff | llm -m gemini-flash-latest "review"`). Free
  tiers may use what is sent to improve the provider's products. Installed by hand (Dec 20,
  not yet signed in): Gemini CLI in WSL (apt's Node 22, `npm install -g --prefix ~/.local
  @google/gemini-cli`; how to install it on the Mac and native Windows is open), Gemini Code
  Assist in VS Code, the Gemini desktop app on Windows (what it may reach locally is
  unchecked). Gemini in Chrome is built in: it reads and acts on open pages, and runs code
  only in Google's sandbox, never locally.
- Google's other agents: Antigravity (an agent manager app, an agent-first IDE and a terminal
  CLI; installed on Windows per user, Dec 20, to compare with Gemini CLI), and the Gemini API
  CLI (`Google.GeminiAPICLI`: models and managed agents for another agent to call, with an
  API key; not installed).
- Browser agents beside the terminal ones: Gemini in Chrome, and Claude in Chrome (an
  extension acting in the real browser, with its logins). Local files and processes stay with
  the terminal agents (Claude Code, Gemini CLI).
- `ctx`: join chosen files into one Markdown text, a heading per path, with a rough token count
  on stderr; presets `ctx dotfiles` and `ctx lesson NAME`; `ctx … | pbcopy`.
- Mobile: Shortcuts fetching files from `raw.githubusercontent.com`, a `snippets/` folder of
  prompts with a picker Shortcut (or the Paste app), and Shortcuts as code with Cherri
  (`.cherri` sources in a `shortcuts/` folder; syntax unchecked).

## Secure Scuttlebutt (later)

The distributed, offline-first social protocol: an interest to look into. First, what is still
alive around it (clients, pubs, successor protocols).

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
