{pkgs, ...}: {
  environment.systemPackages = [pkgs.ghostty];

  hjem.users.bezydeynost.xdg.config.files."ghostty/config".text = ''
    font-family = JetBrainsMono Nerd Font
    font-size = 12.5
    theme = noctalia
  '';
}
