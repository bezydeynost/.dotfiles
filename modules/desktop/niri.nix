{...}: {
  hardware.i2c.enable = true;

  programs.niri.enable = true;

  hjem.users.bezydeynost.xdg.config.files = {
    "niri/config.kdl".source = ../../config/niri/config.kdl;

    "autostart/polkit-gnome-authentication-agent-1.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=PolicyKit Authentication Agent
      Hidden=true
      X-systemd-skip=true
    '';
  };
}
