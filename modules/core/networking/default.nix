{
  networking = {
    enableIPv6 = false;
    nftables.enable = true;
  };
  imports = [
    ./networkmanager.nix
    ./firewall.nix
    ./throne.nix
    ./zapret.nix
  ];
}
