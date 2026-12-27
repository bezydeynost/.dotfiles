{...}: {
  programs.foot = {
    enable = true;

    settings.main = {
      font = "JetBrainsMono Nerd Font:size=12.5";
      include = ["~/.config/foot/themes/noctalia"];
    };
  };

  environment = {
    sessionVariables = {
      TERMINAL = "foot";
    };

    etc."xdg/xdg-terminals.list".text = ''
      foot.desktop
    '';
  };
}
