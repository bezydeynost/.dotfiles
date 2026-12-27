{pkgs, ...}: {
  hardware.amdgpu.overdrive.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      libva
      libva-vdpau-driver
      libvdpau-va-gl
      rocmPackages.clr.icd
    ];
  };

  services.lact.enable = true;

  environment.systemPackages = with pkgs; [
    clinfo
    vulkan-tools
    mesa-demos
  ];
}
