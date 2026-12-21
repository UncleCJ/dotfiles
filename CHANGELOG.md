# Changelog

What these dotfiles gained, newest first, by the day each part came in. Later changes to a part
are noted under it rather than listed again. The commit log has the detail and the why
(`git log -i --grep NAME`); plans are in [ROADMAP.md](ROADMAP.md).

## 2026-12-21

- **A first PowerShell lesson**, `15-objects`: `Get-Command`, `Get-Member`, then filtering,
  sorting and summing on properties where the POSIX reflex reaches for `ls | awk | sort`. Plain
  `pwsh` without a profile, so it renders on the Mac (Homebrew's formula; the cask is gone).

## 2026-12-20

- **Ubuntu under WSL**: chezmoi there reads the Windows checkout through `/mnt/c`. A script
  installs the packages the dotfiles use on Ubuntu (apt; Neovim as a snap, since the pinned
  nvim-treesitter needs 0.12), `fd` and `bat` link to Ubuntu's `fdfind` and `batcat`,
  oh-my-zsh comes as a chezmoi external on Linux, and `~/winhome` links the Windows home. zsh
  and fish find snaps in `/snap/bin`.
- **A `desktop` answer** in `chezmoi init` (no by default under WSL): without a desktop
  session, kitty, `notify`, `glasses` and the authoring tools (`cast`, `tape`, `diagram`,
  `qr`, `tomd`) stay out. Homebrew's files are now macOS-only.

## 2026-12-19

- **Windows 11, the shells**: chezmoi applies here (`.chezmoiignore` leaves out what only
  macOS, Homebrew, kitty or tmux use). PowerShell 7 is Terminal's default, with a short
  `$PROFILE` (vi keys, atuin, zoxide); bash and fish come from MSYS2 in the Windows home, with
  the same `.bashrc`, `config.fish` and `.inputrc` as elsewhere, as Terminal profiles from a
  fragment. All three share one atuin history; bash gained atuin on every OS. Neovim runs with
  its pinned plugins and tree-sitter parsers. A script chezmoi runs there sets the rest: the
  user variables `MSYS2_PATH_TYPE` and `XDG_CONFIG_HOME`, MSYS2's home, and Terminal's default
  profile and font (Fira Code Retina, when installed).
- **Terminal themes on Windows**: kitty's amiga, office and synthwave looks as Windows
  Terminal colour schemes (in the dotfiles fragment), and `theme` in the PowerShell profile to
  switch every profile's colours, font and line height at once, as `theme` does for kitty on
  the Mac. tmux from MSYS2 with the same `.tmux.conf` (true colour in Windows Terminal), and
  `theme` switches its look too.
- **The flazz prompt in bash, fish and PowerShell**, as zsh has it from oh-my-zsh: host ::
  the last three folders, the git branch in <>, %; a failed command's status on the right, and
  <<< in vi normal mode (bash through `.inputrc`; PowerShell shows the mode in the cursor).
  On every OS.

## 2026-12-16

- **git replan, git weeks, git msglint** and the alias **git brief**, from rewriting a
  project's 312-commit history to new message rules. `replan` rebuilds a branch from a plan
  file with `git commit-tree` (new messages, squashes of contiguous commits, merges and dates
  kept, the tip's tree checked). `weeks` lists commits by ISO week and proposes `week/` tags.
  `msglint` checks message form and the trailers a project asks for (`msglint.trailer`).

## 2026-12-08

- **diagram**: flowcharts and plots to a PNG beside the source, its path printed, for agents
  to view or `ocr`: Mermaid (as GitHub and GitLab render it), Graphviz and an `A -> B`
  shorthand, numbers in columns, matplotlib scripts, and each ```mermaid and ```dot block of a
  Markdown file. `-o` for SVG/PDF, `-s` to show it (kitty inline). mermaid-cli joined the
  maximal Brewfile.
- **vision** (first named `look`, which macOS already has): what macOS's Vision finds in an image
  (text, rectangles, shapes, barcodes, scene labels, faces, salient regions, paragraphs and
  tables), one line per finding or `--json`. A sibling of `ocr`, for handing an agent a summary
  instead of the picture.

## 2026-12-07

- **timefeed**: a Claude Code prompt hook with the time, the previous prompt and the current
  working stretch (prompts plus terminal activity from `glasses`), saying once per stretch, past
  90 minutes, that a break may be due. 12-08: a pause before the terminal stretch began now
  ends the working stretch too.
- **spotify-recent**: a launchd agent that merges the last Spotify plays into a play log every
  two hours (personal, macOS).

## 2026-12-06

- **grepsection**: print the Markdown sections whose heading matches a pattern, subsections
  included; for reading long documents a part at a time.

## 2026-12-03

- **ocr**: the text in images, read on-device by macOS's Vision framework, so agents read
  screenshots as text. 12-07: `--json` with boxes, photos read upright. 12-08: installed on
  macOS only.
- **termfeed**: a prompt hook with the commands typed since the last prompt, from atuin. 12-06:
  from every folder, not just the project's. 12-08: says "the user" rather than a name.
- **musicfeed**: a prompt hook with what played on Spotify since the last prompt (runs, gaps,
  what plays now), and the current track in tmux's status line.
- **qr**: QR codes in the terminal or as PNG/SVG/PDF (a uv script with segno). Merged 12-08.
- **Cheat sheets**: a folder for written sheets and freely shared PDFs, with a TSV sheet.
  12-08: `shell-idioms.md` (items and streams, subshells, quoting over ssh, jq and yq,
  parameter expansion, one-liner to script) replaces the TSV sheet and takes in its content.
- **Recipes**: standalone parts others can take one at a time, each a real file that the full
  config includes: Vim, tmux panes, Git shortcuts. 12-04: Git split into shortcuts and linear
  history; a catalog page. 12-07: an article on ground rules for an AI agent (12-08: renamed
  `recipes/agents`).

## 2026-12-02

- **chezmoi** manages the files, from `home/` in this repo (`.chezmoiroot`): first `.vimrc` and
  `.inputrc`, then `.gitconfig`, `.tmux.conf` and the shell rc files; unused old files moved to
  `outdated/`. Machine-specific and private settings go in untracked `*.local` files. 12-06:
  `chezmoi init` asks for vi keys, Brewfile size and the owner's personal setup; the config
  template keeps `sourceDir`. 12-08: macOS-only and personal files gated in `.chezmoiignore`.
  12-10: the Atlassian CLI (`~/ACLI` on PATH) dropped, and `.zprofile` with it.
- **Shell history**: zsh keeps it all (`SAVEHIST=50000`), credentials scrubbed; **atuin** on
  Ctrl-R with folder and time, local only, secret filters on.
- **Shared aliases** in `~/.config/shell/aliases` for zsh and bash, turned into fish
  abbreviations: git (`gs`, `gcf`, `gpf`, …), `bu`, `lg` for lazygit, `grepnot`, eza for
  `ll`/`la`/`l`, `date=gdate`. **zoxide** for jumping. 12-03: `gri`/`gro` with the Git rebase
  aliases.
- **ssh**: a public `~/.ssh/config` (keychain, ControlMaster) including private hosts from
  `~/.ssh/config.d/`; `moshs` for mosh to devices without mosh-server on PATH; `sshv` for vi
  mode in a remote login shell without leaving files there.
- **fish** set up alongside zsh, matching it (PATH, Python env, atuin, zoxide, vi keys,
  ssh-agent); zsh stays the login shell.
- **Command-line editing**: Ctrl-X Ctrl-E (or `v`) opens the line in `$EDITOR` in zsh, bash and
  fish; zsh offers fixes for mistyped commands and shows `--numstat` in `git log` at a terminal.
- **Vim and Neovim**: `.vimrc` trimmed to plain settings for any Vim; Neovim sources it and adds
  pinned plugins (lazy.nvim, which-key, fzf-lua, tree-sitter, gitsigns, blink.cmp) and LSP with
  ruff and basedpyright; spelling in English and Swedish for commit messages, Markdown and text.
  12-03: colours follow the terminal; Swedish spelling only where installed. 12-11: `:grep`
  uses ripgrep within `.gitignore` in both; `,*` searches the word under the cursor.
- **Brewfile**: `~/.Brewfile` replaces `brew.txt`: formulae, casks, taps, uv tools; unused taps
  and casks dropped, `osx-cross/avr` trusted. 12-03: shellcheck. 12-05: split into minimal and
  maximal parts. 12-07: claude-code, GitHub Desktop. 12-10: maximal split into parts that
  `chezmoi init` asks for (embedded-dev, cloud, virtualization, general-dev, gaming, media,
  misc); dependency-only libraries, Karabiner and RealVNC dropped.
- **kitty** instead of Apple Terminal, with the Amiga dark profile (Topaz, Workbench blue, an
  orange AmigaDOS cursor) and tmux colours to match. 12-03: an Office look beside it, switched
  for kitty and tmux together with `theme` (first named `look`). 12-04: copy mode on defaults,
  Ctrl+Insert, PgUp scrollback. 12-06: glow follows the theme's light or dark style. 12-10: a
  Synthwave look (VS Code's SynthWave '84) for tired eyes.
- **tmux**: settings for Neovim, clipboard (OSC 52), mouse, long history, splits in the current
  folder, `prefix h/j/k/l`; status colour by the hour and the host, F12 for nested sessions,
  popups for lazygit and `tmux-z` (a zoxide + fzf session picker). 12-04: pane bindings in their
  own `panes.conf`.
- **notify** and **pomo**: one place notifications go (kitty's OSC 99, else osascript; `-u` only
  when unseen; ntfy for the phone), and a pomodoro timer in the status line. zsh notifies when a
  long command ends unseen; tmux on a bell or after 30 s of quiet.
- **glasses**: a nudge to put on terminal glasses once a stretch of terminal work passes 5
  minutes, acknowledged until the next break. 12-03: silent while acknowledged. 12-06: `snooze`,
  and a MUSIC? hint when nothing has played for 10 minutes.
- **Terminal demos**: `tape` (VHS, scripted), `cast` (asciinema, live) and `dotsandbox` (a
  temporary home with only these dotfiles applied); GIF plus a text transcript that diffs in git.
- **Lessons** in `showcases/`, one habit each, rendered as GIFs, and **habit tips**: zsh prints a
  dimmed hint when an old habit is typed; `habits` counts old against new. 12-03: the Office
  look, a rebase lesson, lessons for Vim and Neovim. 12-09: an images lesson (`diagram`, `ocr`,
  `vision`). 12-11: four editor lessons: moving and returning, files, search and replace,
  the shell.
- **tomd**: PDF, Word, RTF, HTML and more to Markdown on stdout.
- **refill**: medicine pickup and renewal reminders as Apple Reminders, from one TOML file
  (personal, macOS). 12-08: the pickup reminder falls on the earliest allowed date.
- **Claude Code preferences**: `~/.claude/CLAUDE.md` managed here. 12-03: merge means
  fast-forward, no pull requests when working alone; history as context, from git and atuin.
  12-07: a routing table for where knowledge goes, named methods, frugality. 12-08: split into
  `~/.config/agents/ground-rules.md`, portable and agent-agnostic (pasteable into any AI chat),
  which `CLAUDE.md` imports before the machine's own details.
  12-11: modes for time and effort, least technology, open by default, sessions add up; `tomd`
  among the tools.
- **README**: outdated instructions purged. 12-03: setup, adopting one file, syncing a fork.
  12-04: opens as an article on the command-line toolkit.

## 2026-12-01

- **Python**: `python/`, the default environment as a uv project (pinned to 3.14, with a usage
  guide), replacing the old `~/.python3.*-venv` folders; uv-managed Pythons and `uv tool`s.
- **Git**: `merge.ff = only`, the start of a linear history. 12-02: `conflicts` and `resolved`
  aliases. 12-03: `ri` and `onto` for starting a rebase. 12-04: shortcuts and linear history as
  two standalone includes.
- **Machines**: Raspberry Pi package lists in `machines/pi4` and `machines/pi0`.
- **ROADMAP.md**: the modernization plan, guided from 12-02 by a review of the shell history.
  12-08: what was done moved into this changelog.

## Ancient history

- **2022–2023**: settings gathered from a laptop and a Mac: bash split into rc, aliases and
  profile; ssh-agent starters for bash, fish and zsh; fish with oh-my-fish and powerline; zsh
  vi mode; Windows Terminal themes, Chocolatey and MSYS2 package lists; VS Code settings; the
  EurKEY layout; kubectl completion; a described Homebrew package list and paths; pyenv; Git
  settings for a training course; Raspberry Pi package lists.
- **2014–2016**: the first dotfiles: `.gitconfig`, Maven settings, a Solarized terminal, Sublime
  defaults, oh-my-zsh, a bash profile with ssh-pageant, `.vimrc`, irssi, XChat, FlexGet and
  FreeMind configs, and a script to sort Git remotes.
