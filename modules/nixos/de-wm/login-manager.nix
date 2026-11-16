{ pkgs, ... }:
{
  # Документация: https://docs.noctalia.dev/greeter/
  services.displayManager.noctalia-greeter = {
    enable = true;

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };

    settings = {
      session.default = "Niri";
      user.default = "bezydeynost";

      appearance = {
        scheme = "Noctalia";
        theme_mode = "dark";
        hide_logo = false;
      };

      keyboard = {
        layout = "us,ru";
        options = "grp:caps_toggle";
        numlock = true;
      };

      pointer.accel_profile = "flat";

      clock = {
        enabled = true;
        position = "above-panel";
      };
    };
  };
}
