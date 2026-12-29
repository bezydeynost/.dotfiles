{...}: {
  programs.foot = {
    enable = true;

    settings.main = {
      font = "JetBrainsMono Nerd Font:size=13";
      include = ["~/.config/foot/themes/noctalia"];
    };
  };
}
