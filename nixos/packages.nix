{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.luciole.nixosModules.default
  ];

  services = {
    gvfs.enable = true;
    flatpak.enable = true;
    xserver.enable = true;
    printing.enable = true;
    udisks2.enable = true;
    power-profiles-daemon.enable = true;
    upower.enable = true;
  };

  programs = {
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc
        util-linux
        glib
        dbus
        krb5
        zlib
        zstd
        mesa
        libGL
        libglvnd
        freetype
        fontconfig
        cairo
        gdk-pixbuf
        pango
        harfbuzz
        libpng
        expat
        gtk3
        atk
        at-spi2-atk
        webkitgtk_4_1
        libsoup_3
        icu
        nspr
        nss
        kdePackages.qtbase
        kdePackages.qttools
        kdePackages.qtwayland
        kdePackages.qtsvg
        kdePackages.qtimageformats
        libxkbcommon
        wayland
        libX11
        libXext
        libXrandr
        libXrender
        libXcursor
        libXxf86vm
        libXi
        libXfixes
        libxcb
        libxcb-util
        libxcb-keysyms
        libxcb-wm
        libxcb-image
        libxcb-render-util
        xcb-util-cursor
        libxcb-cursor
        dotnet-runtime
      ];
    };

    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs =
          pkgs: with pkgs; [
            libpng
            libepoxy
            pcre2
            double-conversion
            webkitgtk_4_1
            libsoup_3
            libgpg-error
            zstd
            json-glib
            gtk4
            libadwaita
            graphene
          ];
      };
    };

    obs-studio.enableVirtualCamera = true;

    niri.enable = true;
    kdeconnect.enable = true;
    luciole.enable = true;
  };

  environment.sessionVariables = {
    XKB_CONFIG_ROOT = "${pkgs.xkeyboard-config}/share/X11/xkb";
  };

  systemd.tmpfiles.rules = [
    "L+ /usr/share/X11/xkb - - - - ${pkgs.xkeyboard-config}/share/X11/xkb"
  ];

  environment.systemPackages = with pkgs; [
    freshgram-latest
    inputs.agenix.packages.${pkgs.system}.default
    lutris
    tauon
    vscodium
    helium
    nix-init
    opencode
    codex
    inputs.koala-clash.packages.x86_64-linux.default
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.pano-scrobbler-flake.packages.${system}.default
    nicotine-plus
    onlyoffice-desktopeditors
    matugen
    pear-desktop
    aria2
    bibata-cursors
    #adw-gtk3
    colloid-icon-theme
    nwg-look
    kdePackages.qt6ct
    qbittorrent-enhanced
    bitwarden-desktop
    throne
    pavucontrol # PulseAudio Volume Control
    brightnessctl # Brightness control for laptop
    gparted # Форматирование дисков
    localsend # Кидать файлы
    spotify
    micro # Terminal text editor
    parabolic # Frontend yt-dlp
    gnome-calculator # Calculator
    gpu-screen-recorder-gtk # Fast record video
    telegram-desktop
    imgbrd-grabber
    polkit_gnome
    kdePackages.okular
    kdePackages.kdenlive # Видеоредактор
    kdePackages.dolphin
    nautilus
    haruna
    openssl
    wget
    curl
    git-lfs
    gh
    nixfmt
    webkitgtk_6_0
    statix
    gcc
    lazygit
    fsautocomplete
    yt-dlp # Скачивать и смотреть медиа с разных сайтов
    wl-clipboard
    cliphist
    trash-cli
    android-tools # ADB
    better-adb-sync
    v4l-utils
    ffmpeg_7 # Обработка видео. Нужен всегда и везде как зависимость
    svt-av1 # Кодек для рендера в av1 на проце
    imagemagick # Обработка изображений. Мб тоже нужен всегда
    vips # В 4 раза быстрее imagemagick?
    tree # Структура файлов в терминале
    gnugrep # Поиск в терминале
    rsync # Синхронизация файлов
    bat # Аналог cat с подсветкой синтаксиса
    jq
    xrandr # Управление мониторами
    xdg-utils # Set of command line tools that assist applications with a variety of desktop integration tasks
    playerctl # Управление медиа. Плей/пауза и тд
    mediainfo # Info fow FLAC
    amdgpu_top # Tool to display AMD GPU usage
    btop-rocm # Монитор ресурсов в терминале
    nvtopPackages.amd
    icoextract
    rocmPackages.rocm-smi # Чтоб в btop было gpu
    rocmPackages.rocblas # Для работы hip?
    rocmPackages.hipblas # Для работы hip?
    rocmPackages.clr # Для работы hip?
    rocmPackages.rocm-core
    rocmPackages.rocminfo
    fzf # Нечёткий поиск
    killall # Убить процессы. Мем, что в стоке не стоит
    libnotify # Вызов оповещений через "notify-send"
    gallery-dl # Качать много картинок с кучи разных сайтов
    ddcutil # Прикол для управление яркости моего моника
    ddcutil-service # Прикол для управление яркости моего моника
    lm_sensors # Сенсоры
    grim
    slurp
    miller # Like awk, sed, cut, join, and sort for data formats such as CSV, TSV, JSON, JSON Lines, and positionally-indexed
    usbutils # lsusb
    f2fs-tools # f2fs filesystem
    exfat # exFAT filesystem
    xwayland-satellite # Для нири
    xwayland # Для нири
    udiskie
    duf # Место
    eza # Replace for ls
    ncdu # Disk usage analyzer
    man # Documentation
    tldr # Documentation
    wev # Event viewer
    ripdrag # Drag and drop
    gpu-screen-recorder
    microfetch # I use nixos btw
    fastfetch
    nix-melt
    #nur.repos.zerozawa.mikusays
    xhost
    scrcpy
    opus-tools
    chafa
    wooz
    mpvpaper
    #libreoffice-stable # Редактировать документы
    #hunspell # Проверка орфографии для libreoffice
    #hunspellDicts.ru_RU # Словарь для проверки орфографии
    #hunspellDicts.en_US # Словарь для проверки орфографии
    yazi # Terminal File manager
    ffmpegthumbnailer # A lightweight video thumbnailer
    webp-pixbuf-loader # .webp support (what's this?)
    gdk-pixbuf.dev # Library for image loading and manipulation
    libwebp # .webp support
    libjxl # JPEG-XL format support
    libraw # RAW format support
    librsvg # Small library to render SVG images to Cairo surfaces
    jxrlib # JPEG XR image support
    poppler # PDF support
    freetype # Font rendering engine
    picard # Массовый редактор метаданных музыки
    mpv # Смотреть видео
    feh # Нужен в большом количестве софта как зависимость. Может в avif, но криво
    loupe
    krita # Рисовать
    obsidian # Заметки
    neovim
    vim
    glslang
    spirv-cross
    spirv-headers
    spirv-tools
    fontconfig
    zlib
    pamixer # PulseAudio cli (громкость редачу)
    cargo
    go
    gopls
    rust-analyzer
    python313
    glib
    nixd
    nil
    pciutils
    zenity
    nodejs
    protols # LSP
    protobuf
    protoc-gen-go
    protoc-gen-go-grpc
    ventoy-full-gtk
    zip # Архивировать
    unzip # Разархивировать
    unrar # Разархивировать
    gnutar # Для .tar?
    p7zip # Это пакет для 7z?
    bzip2 # .bz2 архивы
    kdePackages.ark
    unar
    pnpm
    python313Packages.pip
    webkitgtk_6_0
    dotnet-sdk_10
    dotnet-sdk_11
    mono
    global
    fpc
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-gtk3-1.1.18"
    "electron-39.8.10"
  ];
}
