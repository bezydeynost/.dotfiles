{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    noctalia
    xwayland-satellite
  ];
}
