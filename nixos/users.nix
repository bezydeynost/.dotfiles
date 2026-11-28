{
  config,
  pkgs,
  ...
}:
let
  username = "bezydeynost";
in
{
  programs.zsh.enable = true;
  users.users.${username} = {
    isNormalUser = true;
    description = username;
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
      "plugdev"
    ];
    shell = pkgs.zsh;
    hashedPasswordFile = config.age.secrets."password".path;
  };
}
