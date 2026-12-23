# Python project

Python 3.15 with a starting script at `src/main.py`.

## Development

With Nix: run `nix develop`. The shell provides Python, Ruff and Pyright;
Python runtime libraries are supplied entirely by Nix. uv is not required or
invoked. Run the script with `python src/main.py`. Check your code with
`ruff check src`, `ruff format --check src`, and `pyright` inside the shell.
Use `ruff format src` to apply formatting.

Without Nix: run `uv sync`, then `uv run python src/main.py`.
uv installs only the dependencies listed in `pyproject.toml`, without
packaging or installing the project itself. It does not install Ruff or
Pyright. `requires-python` selects Python 3.15; no `.python-version` is needed.

For automatic activation, install direnv, configure its shell hook, and run
`direnv allow` once after reviewing `.envrc`. On entry, Nix takes priority;
uv is used only when Nix is absent. Any Nix error stops activation without
falling back to uv. If neither is available, the system
environment is left unchanged. A failed uv sync is reported and retried on the
next load. Without direnv, use the manual commands above.

The uv branch compares `pyproject.toml`, `uv.lock`, and the
project location with the state recorded after the last successful sync.
An unchanged, working environment is only activated: uv is not started.
Changing those files or deleting `.venv` causes synchronization. `uv sync`
may update `uv.lock`; commit that change. Manual changes to installed packages
are not audited on entry: run `uv sync` to repair them. Failed syncs do not
update the recorded state. uv downloads and cache are stored under `.direnv`.
The activation script uses Bash, standard Unix tools and `realpath` for symlink
validation; unsafe or unresolvable writable paths are rejected.

## Dependencies

Add Python dependencies to `pyproject.toml` (or use `uv add`) and add the
corresponding nixpkgs Python packages to `dependencies` in `flake.nix`.
The two environments resolve dependencies independently and need not select
identical versions. Keep `uv.lock` and `flake.lock` in version control.
No runtime libraries are required by the initial script. Both dependency
lists contain commented examples. For instance, add `ps.requests` to the
flake's `dependencies` list and run `uv add requests` to update the uv list.
Adding a library to one environment does not add it to the other.

Change the project name in `pyproject.toml` when starting a real project.
The `src/` directory is yours to organize; no package layout is required.

Neither lock file is included in the template. uv creates `uv.lock` on the
first sync; Nix creates `flake.lock` on the first activation. Commit the lock
files created by the tools you use. Keep `.venv/` and `.direnv/` out of Git.

The first automatic Nix activation creates `flake.lock` if it is missing.
Existing lock files are never updated automatically. If changed inputs require
an update, activation fails: run `nix flake update` manually, then
`direnv reload`. Commit `flake.lock` to preserve the selected revisions.
Symlinked lock files are rejected. Nix flakes must be enabled. Automatic
activation evaluates the project as an explicit path flake, so it also works
when the project is nested inside another Git repository.

`nix flake check` runs Ruff, its formatting check, and Pyright against `src/`.
The template provides a development environment, with no `nix build` output
or packaging configuration. The flake declares Linux and macOS on x86_64
and aarch64; validate on each platform you use.
