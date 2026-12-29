{pkgs, ...}: {
  hardware.i2c.enable = true;

  programs.niri.enable = true;

  xdg.portal.config.niri."org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];

  hjem.users.bezydeynost.xdg.config.files = {
    "niri/config.kdl".text = builtins.replaceStrings
      ["/run/current-system/sw/libexec/polkit-gnome-authentication-agent-1"]
      ["${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"]
      (builtins.readFile ../../config/niri/config.kdl);

    "autostart/polkit-gnome-authentication-agent-1.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=PolicyKit Authentication Agent
      Hidden=true
      X-systemd-skip=true
    '';
  };
}
