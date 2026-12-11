{...}: {
  imports = [
    ../../modules/core
    ../../modules/users/dwaris.nix
    ../../modules/hardware/laptop.nix
    ../../modules/hardware/intel.nix
    ../../modules/hardware/boot.nix
    ../../modules/hardware/printing.nix
    ../../modules/desktop/gnome.nix

    ../../modules/apps

    ./hardware-configuration.nix
  ];

  networking.hostName = "batuu";
  networking.hostId = "264853fa";

  system.stateVersion = "26.05";
}
