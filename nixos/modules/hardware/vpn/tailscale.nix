{
  lib,
  pkgs,
  ...
}: {
  services.tailscale = {
    enable = true;
    useRoutingFeatures = lib.mkDefault "client";
    openFirewall = true;
  };

  networking.firewall.trustedInterfaces = ["tailscale0"];

  # Force tailscaled to use nftables instead of iptables (Critical for clean nftables-only systems)
  systemd.services.tailscaled.serviceConfig.Environment = [
    "TS_DEBUG_FIREWALL_MODE=nftables"
  ];

  systemd.services.tailscale-local-lan = {
    after = ["tailscaled.service"];
    wantedBy = ["multi-user.target"];
    path = [pkgs.iproute2];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      for family in -4 -6; do
        ip $family rule del priority 5260 2>/dev/null || true
        ip $family rule add priority 5260 lookup main suppress_prefixlength 0
      done
    '';
  };
}
