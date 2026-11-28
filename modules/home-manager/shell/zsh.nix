{
  pkgs,
  config,
  ...
}:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autocd = true;

    completionInit = ''
      autoload -U compinit
      if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
        compinit -d ~/.zcompdump
      else
        compinit -C -d ~/.zcompdump
      fi
    '';

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };

    syntaxHighlighting.enable = true;

    # Плюс это https://github.com/ohmyzsh/ohmyzsh/wiki/Cheatsheet
    shellAliases =
      let
        flakeDir = "~/.dotfiles";
      in
      {
        rbs = "sudo nixos-rebuild switch --flake ${flakeDir}";
        rbb = "sudo nixos-rebuild boot --flake ${flakeDir}";
        upd = "sudo nix flake update --flake ${flakeDir}";

        nixgrb = "sudo nix-collect-garbage -d";

        pkgs = "v ${flakeDir}/nixos/packages.nix";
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
        flake = "nvim ${flakeDir}/flake.nix";
      };

    history = {
      size = 10000;
      path = "${config.home.homeDirectory}/.zsh_history";
      ignoreAllDups = true;
      ignoreSpace = true;
    };

    historySubstringSearch = {
      enable = true;
      searchUpKey = [
        "^[[A"
        "$terminfo[kcuu1]"
      ];
      searchDownKey = [
        "^[[B"
        "$terminfo[kcud1]"
      ];
    };

    oh-my-zsh = {
      # https://github.com/ohmyzsh/ohmyzsh
      enable = true;
      plugins = [
        "git"
        "history"
        "colored-man-pages" # Adds colors to man pages
        "copypath" # В терминале "copypath" скопирует нынешний абсолютный путь. Можно "copypath файл или дироктория"
        "dirhistory" # Лютая имба https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/dirhistory
        "extract" # В терминале "extract filename" чтоб разархивировать файл. Одна команда на все архивы
        "safe-paste" # Preventing any code from running while pasting, so you have a chance to review what was pasted
        "universalarchive" # Run "ua <format> <files>"" to compress <files> into an archive file using <format>
      ];
    };
  };

  home.sessionPath = [ "$HOME/.local/bin" ];

  home.packages = with pkgs; [
    zsh-you-should-use # Напомнит, если у написанной команды есть алиас
    zsh-nix-shell # zsh plugin that lets you use zsh in nix-shell shell
    nix-zsh-completions
    zsh-abbr
  ];

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };
}
