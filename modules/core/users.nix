{config, ...}: {
  users.users.bezydeynost = {
    isNormalUser = true;
    description = "bezydeynost";
    extraGroups = [
      "networkmanager"
      "wheel"
      "input"
      "libvirtd"
      "storage"
      "docker"
      "video"
      "i2c"
      "adbusers"
    ];
    shell = config.programs.fish.package;
    hashedPasswordFile = config.age.secrets."password".path;
  };
}
