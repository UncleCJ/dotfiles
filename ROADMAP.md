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

## 3. Shell

- Merge the live `~/.zshrc`/`~/.bashrc`/`~/.zprofile` with `_zshrc`/`_bashrc`; drop what is dead
  (pyenv, Lando, ~/opt, oh-my-zsh leftovers) and keep secrets out.
- Try fish as the interactive shell (there is a 2023 `_config_fish`), with abbreviations for the
  bash habits; bash stays for scripts.
- Prompt and completions that work the same in zsh and fish.

## 4. Editors

- Vim: refresh the 2016 `_vimrc` into a small, modern setup (plugin manager, sensible defaults,
  learning aids). Not neovim.
- VS Code: settings and an extension list kept here (`code_settings.json`,
  `code_extensions.txt` exist), pruned of what is disabled; Claude Code integration; vim keys.

## 5. Machines and packages

- Homebrew: a `Brewfile` (`brew bundle`) instead of `brew.txt`; download throttling settings.
- Remote work: mosh, a tidy `~/.ssh/config`.
- Per-machine package lists live in `machines/` (pi0, pi4 so far); retire what is obsolete
  (chocolatey, msys2 if Windows is no longer used).

## 6. Claude Code

- Keep `~/.claude/CLAUDE.md` (cross-project preferences) here, applied like any other dotfile.

## 7. README (last)

Rewrite the 2016 README into a standard dotfiles README once the above stands:

- What this is, and a screenshot or two (prompt, vim, VS Code).
- Install on a new machine: the one bootstrap command, plus what it needs first (Homebrew, git).
- Layout: what lives where, per machine.
- Tools: shell, editor, Python (uv), the dotfiles manager, with one-line "why"s.
- Daily use: changing a setting, adding a package (`pyadd`, `brew bundle`), syncing.
- Credits and license (choose one; there is none yet).
