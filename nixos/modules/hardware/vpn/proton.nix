{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    # Workaround for nixpkgs-unstable pythonMetadataCheckPhase mismatch (pname vs proton-vpn-gtk-app)
    (proton-vpn.overrideAttrs {
      dontCheckPythonMetadata = true;
    })
  ];
}
