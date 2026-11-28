{
  config,
  pkgs,
  ...
}:
{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        editor = false;
      };
      efi.canTouchEfiVariables = true;
      timeout = 2;
    };

    tmp.cleanOnBoot = true;

    kernelPackages = pkgs.linuxPackages_cachyos;

    extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];

    kernelModules = [
      "v4l2loopback"
      "tun"
    ];

    extraModprobeConfig = ''
      options v4l2loopback exclusive_caps=1 devices=1 video_nr=1 card_label="Virtual Camera"
    '';

    kernelParams = [
      "quiet"
      "splash"
    ];
  };

  security.polkit.enable = true;

  systemd.settings.Manager = {
    DefaultTimeoutStopSec = "10s";
  };
}
