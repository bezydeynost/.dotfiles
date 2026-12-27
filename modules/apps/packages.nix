{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.luciole.nixosModules.default];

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
    lutris
    tauon
    inputs.pano-scrobbler-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
    vscodium
    helium
    nicotine-plus
    onlyoffice-desktopeditors
    matugen
    pear-desktop
    bibata-cursors
    colloid-icon-theme
    nwg-look
    kdePackages.qt6ct
    qbittorrent-enhanced
    bitwarden-desktop
    pavucontrol
    gparted
    localsend
    spotify
    parabolic
    gnome-calculator
    gpu-screen-recorder-gtk
    telegram-desktop
    imgbrd-grabber
    polkit_gnome
    kdePackages.okular
    kdePackages.kdenlive
    kdePackages.dolphin
    kdePackages.ark
    haruna
    webkitgtk_6_0
    ventoy-full-gtk
    zenity
    picard
    mpv
    mpvpaper
    feh
    loupe
    krita
    obsidian
    xhost
    wooz
    gdk-pixbuf.dev
    webp-pixbuf-loader
    libwebp
    libjxl
    libraw
    librsvg
    jxrlib
    freetype
    fontconfig
    zlib
    glib
    inputs.ragenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    xwayland
    free-download-manager
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-gtk3-1.1.18"
    "electron-39.8.10"
  ];
}
