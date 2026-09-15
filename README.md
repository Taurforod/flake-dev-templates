# Project templates

A collection of opinionated Nix flake templates. The repository currently
provides one template for Python 3.14 projects.

## Available templates

| Template | Description |
| --- | --- |
| `python` | Python 3.14 with Nix, uv fallback, Ruff, Pyright, and direnv |

List the templates from a local checkout:

```sh
nix flake show .
```

Create a project from the local checkout:

```sh
nix flake new ./my-python-project \
  --template path:/absolute/path/to/templates#python
```

Create a project from GitHub (replace `OWNER/templates` with the repository):

```sh
nix flake new ./my-python-project \
  --template github:OWNER/templates#python
```

Python is also the default template, so `#python` may be omitted. Review the
generated `.envrc`, enter the project directory, and approve it once:

```sh
cd my-python-project
direnv allow
```

direnv requires approval for each new project and after changes to `.envrc`.

The collection flake has no external inputs and does not need a root
`flake.lock`. The generated Python project creates its own `flake.lock` during
the first successful Nix activation and never updates it automatically.
