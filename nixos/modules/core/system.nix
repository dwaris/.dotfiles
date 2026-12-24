{
  lib,
  pkgs,
  ...
}: {
  # Define a user account. Don't forget to set a password with ‘passwd’.

  nix.channel.enable = false;

  nix.settings = {
    trusted-users = ["root"];
    # enable flakes globally
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    warn-dirty = false;
    auto-optimise-store = true;
  };

  # nh (Nix CLI Helper) configuration & garbage collection
  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep-since 4d --keep 3";
    };
  };

  # Allow only explicitly approved unfree packages
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "antigravity-cli"
      "castlabs-electron" # tidal-hifi
      "discord"
      "discord-unwrapped"
      "plexamp"
      "steam"
      "steam-original"
      "steam-run"
      "steam-unwrapped"
    ];

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.

  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [
      "en_US.UTF-8/UTF-8"
      "de_DE.UTF-8/UTF-8"
    ];
    extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_PAPER = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };
  };

  # Configure console keymap
  console.keyMap = "us";

  environment.defaultPackages = [];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    curl
    rsync

    bottom
    lm_sensors

    pciutils
    usbutils
    lsof
    file
  ];

  programs.git = {
    enable = true;
    lfs.enable = true;
  };
  programs.vim = {
    enable = true;
    defaultEditor = true;
  };
  programs.nano.enable = false;

  documentation = {
    enable = true;
    doc.enable = false;
    info.enable = false;
    nixos.enable = false;
    man.enable = true;
  };

  zramSwap.enable = true;

  services.journald.settings.Journal.SystemMaxUse = "200M";

  services.kmscon.enable = true;

  system.tools.nixos-generate-config.enable = false;
}
