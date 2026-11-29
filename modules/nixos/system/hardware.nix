{ pkgs, ... }:
{
  hardware.cpu.intel.updateMicrocode = true;
  powerManagement.cpuFreqGovernor = "performance";
  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  hardware.keyboard.qmk.enable = true;
  hardware.i2c.enable = true;
  hardware.amdgpu.overdrive.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      libva
      libva-vdpau-driver
      libvdpau-va-gl
      rocmPackages.clr.icd
    ];
  };

  services.lact.enable = true;

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 20;
    priority = 100;
  };

  services.fstrim = {
    enable = true;
    interval = "weekly";
  };

  security.rtkit.enable = true;

  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  environment.systemPackages = with pkgs; [
    qmk
    qmk-udev-rules
    qmk_hid
    via
    clinfo
    vulkan-tools
    mesa-demos
  ];

  services.udev.packages = [
    (pkgs.writeTextDir "etc/udev/rules.d/61-no-fake-gamepad.rules" ''
      # CIDOO QK75 — System Control (фейковый джойстик)
      SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30cc", ENV{ID_INPUT_JOYSTICK}=="1", OWNER="root", GROUP="root", MODE="0600"
      SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30cc", ENV{ID_INPUT_JOYSTICK}=="1", ENV{ID_INPUT_JOYSTICK}=""

      # VXE R1 SE+ (донгл) — интерфейсы с ABS-осями
      SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="1085", ENV{ID_INPUT_JOYSTICK}=="1", OWNER="root", GROUP="root", MODE="0600"
      SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="1085", ENV{ID_INPUT_JOYSTICK}=="1", ENV{ID_INPUT_JOYSTICK}=""
    '')
  ];

  services.udev.extraRules = ''
    # CIDOO QK75: hidraw для VIA/QMK
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30cc", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"

    # VXE R1 SE+: hidraw для утилиты
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="1085", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"

    SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_JOYSTICK}=="1", MODE="0660", GROUP="input", TAG+="uaccess"

    # Шаблон под конкретный джойстик, если понадобится:
    # SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="XXXX", ATTRS{idProduct}=="YYYY", MODE="0660", GROUP="input", TAG+="uaccess"
  '';

  fileSystems = {
    "/mnt/HDD1" = {
      device = "/dev/disk/by-uuid/72fa6ecf-de34-4df9-990f-f4f85785ddf7";
      fsType = "ext4";
      options = [
        "defaults"
        "noatime"
        "nosuid"
        "nodev"
        "nofail"
        "noauto"
        "x-gvfs-show"
        "x-systemd.automount"
        "x-systemd.idle-timeout=600"
      ];
    };

    "/mnt/HDD2" = {
      device = "/dev/disk/by-uuid/2f934d2b-ad39-46c8-a4ce-ea6a6b6e1912";
      fsType = "ext4";
      options = [
        "defaults"
        "noatime"
        "nosuid"
        "nodev"
        "nofail"
        "noauto"
        "x-gvfs-show"
        "x-systemd.automount"
        "x-systemd.idle-timeout=600"
      ];
    };

    "/mnt/SSD" = {
      device = "/dev/disk/by-uuid/4de9ac9a-a5d1-4876-a2ca-d5a019b6da16";
      fsType = "ext4";
      options = [
        "defaults"
        "noatime"
        "nosuid"
        "nodev"
        "nofail"
        "noauto"
        "x-gvfs-show"
        "x-systemd.automount"
        "x-systemd.idle-timeout=600"
      ];
    };
  };
}
