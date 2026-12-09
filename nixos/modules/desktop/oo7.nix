{pkgs, ...}: {
  services.gnome.gnome-keyring.enable = false;

  services.oo7.enable = true;
  environment.sessionVariables.SSH_AUTH_SOCK = "$HOME/.bitwarden-ssh-agent.sock";

  environment.systemPackages = with pkgs; [
    libsecret
  ];
}
