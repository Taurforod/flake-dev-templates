{
  description = "Python 3.14 project";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      perSystem = system:
        let
          pkgs = import nixpkgs { inherit system; };
          python = pkgs.python314;
          dependencies = ps: [
            # Add Python dependencies for Nix here, for example:
            # ps.requests
            # Add their uv equivalents separately in pyproject.toml.
          ];
          environment = python.withPackages dependencies;
        in {
          devShells.default = pkgs.mkShell {
            packages = [ environment pkgs.ruff pkgs.pyright ];
          };
          checks = {
            quality = pkgs.runCommand "python-project-quality" {
              nativeBuildInputs = [ environment pkgs.ruff pkgs.pyright ];
            } ''
              mkdir project
              cp -r ${./src} project/src
              cp ${./pyproject.toml} project/pyproject.toml
              cd project
              ruff check --no-cache src
              ruff format --check --no-cache src
              pyright --pythonpath ${environment}/bin/python
              touch "$out"
            '';
          };
        };
    in {
      devShells = forAllSystems (system: (perSystem system).devShells);
      checks = forAllSystems (system: (perSystem system).checks);
    };
}
