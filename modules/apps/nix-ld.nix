{pkgs, ...}: {
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      glib
      dbus
      krb5
      icu
      nspr
      nss
      mesa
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
      at-spi2-core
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
      libxcb-cursor
    ];
  };
}
