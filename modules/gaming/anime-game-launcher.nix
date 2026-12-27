{inputs, ...}: {
  imports = [inputs.aagl.nixosModules.default];
  programs.anime-game-launcher = {
    enable = true;
  };

  aagl.enableNixpkgsReleaseBranchCheck = false;
}
