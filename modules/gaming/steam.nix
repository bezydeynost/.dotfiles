{ pkgs, ... }: {
  programs = {
    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-cachyos-bin ];
      protontricks.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
    gamemode = {
      enable = true;
      enableRenice = true;
      settings.general = {
        desiredgov = "performance";
        renice = 10;
      };
    };
    gamescope.enable = true;
  };
}
