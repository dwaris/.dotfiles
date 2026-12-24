{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    (brave-origin.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    })
    tor-browser
  ];

  programs.firefox = {
    enable = true;
    policies = {
      DisableTelemetry = true;
      OfferToSaveLoginsDefault = false;
      HttpsOnlyMode = "enabled";
      EnableTrackingProtection = {
        Category = "strict";
      };
      AIControls = {
        Default = {
          Value = "blocked";
          Locked = true;
        };
        Translations = {
          Value = "available";
        };
      };
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          private_browsing = true;
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          private_browsing = true;
        };
        "floccus@handmadeideas.org" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/floccus/latest.xpi";
        };
        "vpn@proton.ch" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/proton-vpn-firefox-extension/latest.xpi";
          private_browsing = true;
        };
      };
    };
  };

  programs.chromium = {
    enable = true;
    extensions = [
      "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
      "fnaicdffflnofjppbagibeoednhnbjhg" # floccus
      "jplgfhpmjnbigmhklmmbgecoobifkmpa" # Proton VPN
    ];
    extraOptsRecommended = {
      PasswordManagerEnabled = false;
      AutofillCreditCardEnabled = false;
    };
  };
}
