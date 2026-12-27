let
  mountOptions = [
    "defaults"
    "noatime"
    "nosuid"
    "nodev"
    "nofail"
    "noauto"
    "x-gvfs-show"
  ];
in {
  fileSystems = {
    "/mnt/HDD1" = {
      device = "/dev/disk/by-uuid/72fa6ecf-de34-4df9-990f-f4f85785ddf7";
      fsType = "ext4";
      options = mountOptions;
    };

    "/mnt/HDD2" = {
      device = "/dev/disk/by-uuid/2f934d2b-ad39-46c8-a4ce-ea6a6b6e1912";
      fsType = "ext4";
      options = mountOptions;
    };
  };
}
