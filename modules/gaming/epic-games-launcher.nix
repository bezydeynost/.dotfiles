{ inputs, ... }: {
  imports = [ inputs.epic-games-launcher.nixosModules.default ];
  programs.epic-games-launcher = {
    enable = true;
  };
}
