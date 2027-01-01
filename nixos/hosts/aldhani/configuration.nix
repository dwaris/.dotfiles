{pkgs, ...}: {
  imports = [
    ../../modules/users/dwaris.nix
    ../../modules/hardware/laptop.nix
    ../../modules/hardware/secure-boot.nix
    ../../modules/hardware/zfs-home.nix
    ../../modules/hardware/vpn/wireguard.nix
    ../../modules/hardware/vpn/tailscale.nix
    ../../modules/hardware/vpn/proton.nix

    ../../modules/desktop/hyprland.nix
    ../../modules/desktop/oo7.nix

    ../../modules/apps
  ];

  networking.hostName = "aldhani";
  networking.hostId = "2ffb69ed";

  boot.kernelParams = [
    "iommu=pt"
  ];

  boot.extraModprobeConfig = ''
    options zfs zfs_arc_max=8589934592
    options psmouse synaptics_intertouch=1
  '';

  environment.systemPackages = with pkgs; [
    remmina
  ];

  systemd.services.alsa-init = {
    description = "Initialize ALSA sound cards and UCM";
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      SuccessExitStatus = [0 99];
      ExecStart = "${pkgs.alsa-utils}/bin/alsactl init";
    };
  };

  hardware.amdgpu.opencl.enable = true;

  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_lavd";
  };

  services.fprintd.enable = false;

  system.stateVersion = "23.11";
}
