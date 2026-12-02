{pkgs, ...}: let
  # Workaround for NixOS/nixpkgs#587050 (upstream PR NixOS/nixpkgs#596428):
  # Discord's new updater only loads local modules when build_info.json sets
  # disableUpdater and localModulesRoot.
  discordPatched =
    if pkgs.discord ? unwrappedDiscord
    then
      pkgs.discord.override {
        unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
          nativeBuildInputs = (old.nativeBuildInputs or []) ++ [pkgs.jq];
          postInstall =
            (old.postInstall or "")
            + ''
              for app in $out/opt/*/; do
                jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
                  "$app/resources/build_info.json" > build_info.json
                install -m444 build_info.json "$app/resources/build_info.json"
              done
            '';
        });
      }
    else pkgs.discord;
in {
  environment.systemPackages = [
    discordPatched
    pkgs.element-desktop
    pkgs.thunderbird
  ];
}
