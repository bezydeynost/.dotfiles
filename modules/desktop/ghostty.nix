{pkgs, ...}: {
  environment = {
    systemPackages = [pkgs.ghostty];
    sessionVariables.TERMINAL = "ghostty";

    etc."xdg/xdg-terminals.list".text = ''
      com.mitchellh.ghostty.desktop
    '';
  };

  hjem.users.bezydeynost.xdg.config.files."ghostty/config".text = ''
    font-family = JetBrainsMono Nerd Font
    font-size = 13
    theme = noctalia
    confirm-close-surface = false
  '';
}
