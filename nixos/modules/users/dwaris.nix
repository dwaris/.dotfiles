{pkgs, ...}: let
  username = "dwaris";
in {
  imports = [
    ../dev
  ];

  programs.nh.flake = "/home/${username}/Projects/dotfiles/nixos";

  nix.settings.trusted-users = [username];

  users.groups.${username} = {
    gid = 1000;
  };

  users.users.${username} = {
    isNormalUser = true;
    uid = 1000;
    group = username;
    description = username;
    extraGroups = [
      "wheel"
      "networkmanager"
      "dialout"
    ];
    shell = pkgs.zsh;
  };
}
