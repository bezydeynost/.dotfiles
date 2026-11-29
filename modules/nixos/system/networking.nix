{
  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    nftables.enable = true;
    firewall.enable = false;
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];
  };

  programs.koala-clash.enable = true;

  programs.throne = {
    enable = true;
    tunMode = {
      enable = true;
      setuid = true;
    };
  };

  services.zapret-discord-youtube = {
    enable = true;
    configName = "general(ALT13)";
    gameFilter = "null";
  };
}
