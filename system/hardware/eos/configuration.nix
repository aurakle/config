{ config, ... }:

{
  networking.hostName = "eos";

  services.xserver.videoDrivers = [ "amdgpu" ];

  # Load wifi adapter driver
  boot.extraModulePackages = with config.boot.kernelPackages; [
    rtl8812au
  ];
}
