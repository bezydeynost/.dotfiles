{ config, pkgs, ... }: {
  services.mihomo = {
    enable = true;
    configFile = "/etc/mihomo/config.yaml";
    tunMode = false;
    webui = pkgs.metacubexd;
  };
}
