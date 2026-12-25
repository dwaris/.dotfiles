{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ../hardware/printing.nix
  ];

  hardware.graphics.enable = true;
  hardware.bluetooth = {
    enable = lib.mkDefault true;
    powerOnBoot = lib.mkDefault false;
  };

  fonts.packages = with pkgs; [
    ibm-plex
    nerd-fonts.blex-mono
    nerd-fonts.symbols-only

    noto-fonts
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
  ];

  services.fwupd.enable = true;
  services.smartd.enable = true;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    extraLadspaPackages = [pkgs.deepfilternet];
    extraLv2Packages = [pkgs.lsp-plugins];
  };

  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos;
    settings = {
      cgroup_realtime_workaround = lib.mkForce false;
    };
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        pkgs.icu
        pkgs.libxcrypt-legacy
        pkgs.libgpg-error
      ];
    };
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
  };

  services.speechd.enable = lib.mkForce false;

  security.pki.certificateFiles = [../../certs/root_ca.crt];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  environment.systemPackages = with pkgs; [
    wl-clipboard
  ];
}
