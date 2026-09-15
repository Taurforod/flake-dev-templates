{
  description = "A collection of project templates";

  outputs = { self }: {
    templates.python = {
      path = ./python;
      description = "Python 3.14 with Nix, uv, Ruff, Pyright, and direnv";

      welcomeText = ''
        # Python project

        The project uses Nix when it is installed and uv otherwise.

        Review `.envrc`, then enable automatic activation:

            direnv allow

        Validate the project with:

            nix flake check
      '';
    };

    templates.default = self.templates.python;
  };
}
