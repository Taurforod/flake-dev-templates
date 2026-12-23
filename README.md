# Project templates

A collection of opinionated Nix flake templates. The repository currently
provides one template for Python 3.15 projects.

## Available templates

| Template | Description                                                                                        |
| -------- | -------------------------------------------------------------------------------------------------- |
| `python` | Python 3.15, Ruff and Pyright through Nix; uv when Nix is absent; automatic activation with direnv |

## Getting started

With Nix installed and flakes enabled, list the available templates:

```sh
nix flake show github:Taurforod/flake-dev-templates
```

Create a Python project:

```sh
nix flake new ./my-python-project \
  --template github:Taurforod/flake-dev-templates#python

cd my-python-project
```

Python is also the default template, so `#python` may be omitted.

If direnv is installed and its shell hook is configured, review the generated
`.envrc`, approve it, then run the starting script:

```sh
direnv allow
python src/main.py
```

direnv requires approval for each new project and after changes to `.envrc`.
Without direnv, enter the environment manually:

```sh
nix develop
python src/main.py
```

To use an existing empty directory, run this command inside it instead of
`nix flake new`:

```sh
nix flake init \
  --template github:Taurforod/flake-dev-templates#python
```

## Environments and dependencies

When Nix is installed, automatic activation uses the flake exclusively. A Nix
error stops activation. uv is used only when Nix is absent.

The collection flake has no external inputs and does not need a root
`flake.lock`. The generated Python project creates its own `flake.lock` during
the first Nix activation if it is missing. Automatic activation never updates
an existing lock file; use `nix flake update` for intentional updates and
commit the resulting lock file.

See the [Python template README](python/README.md) for adding dependencies,
running checks, and working with uv. Without Nix, copy the contents of
`python/`, including hidden files, into your project and follow those uv
instructions.

Each generated project is an independent copy. Later changes to this template
repository are not applied to existing projects automatically.
