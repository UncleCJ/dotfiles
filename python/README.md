# python/

The default Python environment: what `python`, `ipython` and `jupyter lab` mean in any folder.
Per-project work uses the project's own `pyproject.toml` + `.venv` instead (direnv activates it).

- `pyproject.toml` + `uv.lock`: the package list, versioned here.
- The environment is built outside the repo, in `~/.local/share/python-default`, and its `bin/`
  is put first on PATH by the shell rc.
- Shell helpers: `pyadd <pkg>` / `pyrm <pkg>` change the list, `pysync` rebuilds,
  `pyup` upgrades everything (`uv lock --upgrade`).

Command-line tools (ruff, ty, nbdime, marimo, mpremote, ...) are `uv tool install`s, not here.
