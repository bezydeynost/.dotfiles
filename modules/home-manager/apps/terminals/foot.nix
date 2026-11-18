{...}: {
  programs.foot = {
    enable = true;

    settings = {
      main = {
        dpi-aware = "no";
        font = "Liberation Mono:size=13";
        font-bold = "Liberation Mono:weight=bold:size=13";
        font-bold-italic = "Liberation Mono:weight=bold:slant=italic:size=13";
        font-italic = "Liberation Mono:slant=italic:size=13";
        pad = "5x5";
        include = "~/.config/foot/themes/noctalia";
      };

      mouse.hide-when-typing = "yes";
    };
  };
}
