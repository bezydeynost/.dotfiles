{
  imports = [
    ./amdgpu.nix
    ./bluetooth.nix
    ./hardware-configuration.nix
    ./peripherals.nix
    ./storage.nix
    ./zram.nix

    ../../modules/core
    ../../modules/cli
    ../../modules/desktop
    ../../modules/apps
    ../../modules/gaming
  ];

  networking.hostName = "cv02";
  system.stateVersion = "26.11";
}
