{pkgs, ...}: {
  environment.sessionVariables.EDITOR = "hx";

  hjem.users.bezydeynost = {
    packages = [pkgs.helix];
    xdg.config.files = {
      "helix/config.toml".source = (pkgs.formats.toml {}).generate "hx_config.toml" {
        theme = "noctalia";
        editor = {
          auto-format = true;
          color-modes = true;
          lsp.display-messages = false;
        };
      };

      "helix/languages.toml".source = (pkgs.formats.toml {}).generate "hx_languages.toml" {
        language = [
          {
            name = "nix";
            auto-format = true;
            formatter = {
              command = "nixfmt";
              args = ["-"];
            };
          }
          {
            name = "python";
            auto-format = true;
          }
          {
            name = "rust";
            auto-format = true;
            language-servers = ["rust-analyzer"];
          }
          {
            name = "kdl";
            auto-format = true;
          }
        ];
      };
    };
  };
}
