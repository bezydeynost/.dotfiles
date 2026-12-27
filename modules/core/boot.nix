{
  lib,
  pkgs,
  ...
}: {
  hardware.enableRedistributableFirmware = true;

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        editor = false;
      };
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };

    tmp.cleanOnBoot = true;

    kernelPackages = lib.mkDefault pkgs.linuxPackages_cachyos;

    kernelModules = ["tun"];

    kernelParams = ["quiet"];
  };

  systemd.settings.Manager.DefaultTimeoutStopSec = "10s";
}
