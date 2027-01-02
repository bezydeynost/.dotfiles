{
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.luciole.nixosModules.default ];

  services = {
    xserver.enable = true;
    printing.enable = true;
    udisks2.enable = true;
    power-profiles-daemon.enable = true;
    upower.enable = true;
  };

  programs = {
    kdeconnect.enable = true;
    luciole.enable = true;
  };

  environment.systemPackages = with pkgs; [
    freshgram-latest
    rust-rover
    tauon
    fooyin
    inputs.pano-scrobbler-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
    vscodium
    helium
    nicotine-plus
    onlyoffice-desktopeditors
    qbittorrent-enhanced
    bitwarden-desktop
    gparted
    parabolic
    gnome-calculator
    gpu-screen-recorder-gtk
    imgbrd-grabber
    kdePackages.okular
    kdePackages.kdenlive
    kdePackages.ark
    kdePackages.dolphin
    ventoy-full-gtk
    zenity
    mpv
    mpvpaper
    loupe
    krita
    obsidian
    free-download-manager
    pavucontrol
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-gtk3-1.1.18"
    "electron-39.8.10"
  ];
}
