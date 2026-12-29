{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    steam-run
    mangohud
    wineWow64Packages.stable
    winetricks
    protontricks
    goverlay
    faugus-launcher
    protonplus
    portprotonqt
    lutris
  ];
}
