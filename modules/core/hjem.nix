{inputs, ...}: {
  hjem = {
    extraModules = [
      inputs.nixcord.hjemModules.nixcord
      inputs.spicetify-nix.hjemModules.default
    ];

    users.bezydeynost = {
      enable = true;
      directory = "/home/bezydeynost";
      user = "bezydeynost";
    };
  };
}
