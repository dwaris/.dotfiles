{...}: {
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSOverTLS = "opportunistic";
      LLMNR = "false";
      MulticastDNS = "false";
      FallbackDNS = [
        "176.9.93.198#dnsforge.de"
        "176.9.1.117#dnsforge.de"
        "2a01:4f8:151:34aa::198#dnsforge.de"
        "2a01:4f8:141:316d::117#dnsforge.de"
      ];
    };
  };
}
