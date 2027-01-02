{ ... }: {
  hardware.i2c.enable = true;

  programs.niri.enable = true;

  xdg.portal.config.niri."org.freedesktop.impl.portal.FileChooser" = [
    "luciole"
    "gtk"
  ];
}
