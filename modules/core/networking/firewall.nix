{
  networking.firewall = {
    enable = true;
    trustedInterfaces = [
      "mihomo"
      "throne-tun"
    ];
  };
}
