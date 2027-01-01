{...}: {
  networking.networkmanager = {
    enable = true;
    wifi = {
      macAddress = "stable-ssid";
      powersave = false;
    };
  };

  systemd.services.NetworkManager-wait-online.enable = false;
}
