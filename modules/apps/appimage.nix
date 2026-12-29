{ pkgs, ... }: {
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs =
        pkgs: with pkgs; [
          webkitgtk_4_1
          libsoup_3
        ];
    };
  };
}
