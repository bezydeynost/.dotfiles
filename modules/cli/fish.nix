{ pkgs, ... }:
let
  flakeDir = "~/.dotfiles";
in
{
  users.defaultUserShell = pkgs.fish;

  programs.fish = {
    enable = true;
    vendor.config.enable = true;
    vendor.functions.enable = true;
    shellAliases = {
      v = "nvim";
      rm = "rm -i";
      ls = "eza --icons=auto";
      ll = "eza -l --icons=auto";
      la = "eza -la --icons=auto";
      lt = "eza --tree --icons=auto";
      llt = "eza -l --tree --icons=auto";
      y = "yazi";
      b = "btop";
      cat = "bat";
      f = "fastfetch";
      flake = "nvim ${flakeDir}/flake.nix";
      py = "python";
      find = "fd";
      niriconf = "nvim ${flakeDir}/config/niri/config.kdl";
      pkgs = "nvim ${flakeDir}/modules/apps/packages.nix";
      pkgs-cli = "nvim ${flakeDir}/modules/cli/packages.nix";
    };

    interactiveShellInit = ''
      set -U fish_greeting ""
      fish_add_path $HOME/.local/bin
      function printf
        if test (count $argv) -gt 0; and string match -q '*2J*' -- "$argv[1]"
          clear
        else
          builtin printf $argv
        end
      end
    '';
  };

  hjem.users.bezydeynost.packages = with pkgs.fishPlugins; [
    autopair
    git-abbr
    sponge
  ];
}
