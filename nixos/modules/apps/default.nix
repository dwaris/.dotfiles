{pkgs, ...}: {
  imports = [
    ./backup.nix
    ./browser.nix
    ./communication.nix
    ./development.nix
    ./media.nix
  ];

  environment.systemPackages = with pkgs; [
    bitwarden-desktop
  ];
}
