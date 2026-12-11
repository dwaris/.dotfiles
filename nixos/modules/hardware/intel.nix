{pkgs, ...}: {
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
    intel-compute-runtime-legacy1
  ];

  services.thermald.enable = true;
}
