{pkgs, ...}: {
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs:
        with pkgs; [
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
}
