# python/

How Python is set up on this Mac, and how to use it. Everything is [uv](https://docs.astral.sh/uv/).

## The three layers

| Layer | What | Where |
|---|---|---|
| Python versions | 3.12–3.15, installed by uv; 3.14 is the default (`python`, `python3`) | `~/.local/share/uv/python`, shims in `~/.local/bin` |
| Command-line tools | ruff, ty, basedpyright, nbdime, marimo, mpremote, esptool, ipython | `uv tool install …`, one isolated env each, commands in `~/.local/bin` |
| The default environment | numpy, pandas, polars, matplotlib, seaborn, scikit-learn, jupyterlab, … | defined here (`pyproject.toml`, `uv.lock`, `.python-version`), built in `~/.local/share/python-default`, first on PATH |

Projects override the default: their own `.venv`, activated by direnv when you `cd` in.

## Everyday

    python / ipython            # the default env, anywhere
    jupyter lab                 # the default env's JupyterLab, anywhere
    pyadd networkx              # add a package to the default env (pyrm removes)
    pyup                        # upgrade the default env (uv lock --upgrade + sync)
    uv tool install httpie      # a new command-line tool
    uv tool upgrade --all       # upgrade all tools

Never `pip install` into the default env or a Homebrew Python: use `pyadd` or a project.

## A new project

    mkdir thing && cd thing
    uv init                     # pyproject.toml, .python-version (pin with: uv python pin 3.14)
    uv add requests             # dependencies; `uv add --dev pytest ruff` for dev tools
    echo 'uv sync --quiet; export VIRTUAL_ENV="$PWD/.venv"; PATH_add "$VIRTUAL_ENV/bin"' > .envrc
    direnv allow                # from now on, cd in = env active
    uv run python main.py       # or just python, with direnv

Commit `pyproject.toml`, `uv.lock` and `.python-version`; ignore `.venv/`.

A single script can carry its own dependencies instead (PEP 723):

    uv add --script tool.py requests   # writes a `# /// script` header
    uv run tool.py                     # builds a throwaway env from the header

## Notebooks

- **marimo** (notebooks as plain `.py` files, reactive, diff well in git):
  `marimo edit notebook.py`; with `--sandbox` it keeps the notebook's dependencies inline, like a
  PEP 723 script.
- **Jupyter**: `jupyter lab` from the default env; in a project, `uv add --dev ipykernel` and pick
  the project's `.venv` as kernel. `jupytext` pairs `.ipynb` with a `.py` for clean diffs;
  `nbdime` (`nbdiff`, git integration) diffs notebooks.

## Linting and types

    ruff check . && ruff format .       # lint, format
    ty check                            # type check (basedpyright as a second opinion)

## VS Code

- Default interpreter: `~/.local/share/python-default/bin/python` (user setting
  `python.defaultInterpreterPath`). In a project, pick its `.venv` (VS Code usually offers it).
- Extensions to prefer: Python + Jupyter (Microsoft), Ruff (`charliermarsh.ruff`), and either
  Pylance or a ty/basedpyright extension for types.

## Raspberry Pi Pico / MicroPython

    mpremote connect list               # find the board
    mpremote cp main.py :               # copy, then `mpremote repl`

Host-side libraries (stubs, CircuitPython helpers) belong in the hardware project's own uv project.
