{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    bibata-cursors
    colloid-icon-theme
    nwg-look
    kdePackages.qt6ct
    noctalia
  ];
}
