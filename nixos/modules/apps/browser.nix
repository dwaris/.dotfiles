{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    (brave-origin.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    })
    firefox
    tor-browser
  ];
}
