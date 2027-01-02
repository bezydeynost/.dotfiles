{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    steam-run
    mangohud
    wineWow64Packages.stable
    winetricks
    protontricks
    faugus-launcher
    protonplus
    portprotonqt
  ];
}
