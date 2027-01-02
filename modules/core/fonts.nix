{ pkgs, ... }: {
  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
      corefonts
      liberation_ttf
      dejavu_fonts
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Noto Serif" ];
        sansSerif = [ "Noto Sans" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  #systemd.user.services.sync-fonts = {
  #  description = "Copy system fonts to ~/.local/share/fonts for OnlyOffice";
  #  wantedBy = [ "default.target" ];
  #  serviceConfig.Type = "oneshot";
  #  script = ''
  #    mkdir -p "$HOME/.local/share/fonts/nix"
  #    ${pkgs.rsync}/bin/rsync -rtL --delete --chmod=D755,F644 \
  #      /run/current-system/sw/share/X11/fonts/ \
  #      "$HOME/.local/share/fonts/nix/"
  #  '';
  #};
}
