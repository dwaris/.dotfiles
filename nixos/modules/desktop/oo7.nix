{pkgs, ...}: let
  oo7Askpass = pkgs.writeShellScript "oo7-ssh-askpass" ''
    prompt="$1"
    # Match OpenSSH ssh, ssh-add, and ssh-keygen prompts (quoted or unquoted)
    key=$(printf '%s\n' "$prompt" \
      | ${pkgs.gnused}/bin/sed -nE "s|^Enter passphrase for (key )?['\"]?([^'\":]+)['\"]?.*|\2|p")

    if [ -n "$key" ]; then
      pass=$(${pkgs.libsecret}/bin/secret-tool lookup service ssh-key path "$key" 2>/dev/null)
      if [ -n "$pass" ]; then
        printf '%s\n' "$pass"
        exit 0
      fi
    fi

    if [ -n "''${DISPLAY:-}" ] || [ -n "''${WAYLAND_DISPLAY:-}" ]; then
      exec ${pkgs.kdePackages.kdialog}/bin/kdialog --title "SSH Passphrase" --password "$prompt"
    fi

    IFS= read -rs -p "$prompt" pass </dev/tty
    printf '\n' >&2
    printf '%s\n' "$pass"
  '';
in {
  services.gnome.gnome-keyring.enable = false;

  services.oo7.enable = true;

  programs.ssh = {
    startAgent = true;
    enableAskPassword = true;
    askPassword = "${oo7Askpass}";
  };

  environment.sessionVariables.SSH_ASKPASS_REQUIRE = "force";

  environment.systemPackages = with pkgs; [
    libsecret
  ];
}
