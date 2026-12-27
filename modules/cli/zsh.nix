{config, ...}: let
  home = config.users.users.bezydeynost.home;
  flakeDir = "${home}/.dotfiles/nix";
in {
  programs = {
    zsh = {
      enable = true;
      enableCompletion = true;

      histSize = 10000;
      histFile = "${home}/.zsh_history";
      setOptions = [
        "HIST_IGNORE_ALL_DUPS"
        "HIST_IGNORE_SPACE"
        "SHARE_HISTORY"
        "HIST_FCNTL_LOCK"
      ];

      autosuggestions = {
        enable = true;
        strategy = [
          "history"
          "completion"
        ];
      };

      syntaxHighlighting.enable = true;

      ohMyZsh = {
        enable = true;
        plugins = [
          "git"
          "history"
          "colored-man-pages"
          "copypath"
          "dirhistory"
          "extract"
          "safe-paste"
          "universalarchive"
        ];
      };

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
        py = "python";
        find = "fd";
        niriconf = "nvim ${flakeDir}/config/niri/config.kdl";
      };

      interactiveShellInit = ''
        source ${config.hjem.users.bezydeynost.environment.loadEnv}
      '';
    };

    fzf = {
      fuzzyCompletion = true;
      keybindings = true;
    };
  };
}
