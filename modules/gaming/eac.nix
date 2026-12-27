{
  inputs,
  lib,
  ...
}: {
  imports = with inputs.nix-cachyos-kernel.nixosModules; [
    cachyos-eac
    epic-eac
  ];

  cachyos-eac.enableBootloader = true;

  specialisation.eac-gaming.configuration = {
    cachyos-eac.enable = true;
    services.epic-eac.enable = true;
    boot.extraModulePackages = lib.mkForce [];
    boot.kernelModules = lib.mkForce ["tun"];
  };
}
