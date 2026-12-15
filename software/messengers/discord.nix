{ config, lib, ... }:

let
  any-user-has-discord-enabled = builtins.any (user: config.home-manager.users.${user}.software.messengers.discord.enable) (builtins.attrNames config.home-manager.users);
in
{
  config = {
    home-manager.sharedModules = [
      ({ config, lib, pkgs, ... }: {
        options.software.messengers.discord.enable = lib.mkEnableOption "Enable Discord chat";
        config = lib.mkIf config.software.messengers.discord.enable {
          assertions = [
            {
              assertion = config.software.desktop-environments.plasma.enable;
              message = "A desktop environment is required to enable Discord";
            }
          ];

          # NOTE:
          # This package fix is due to a change in the Linux discord client.
          #
          # SEE:
          # https://github.com/NixOS/nixpkgs/issues/587050#issuecomment-7146394872
          nixpkgs.overlays = [
            (self: super: {
              discord = super.discord.override {
                unwrappedDiscord = super.discord.unwrappedDiscord.overrideAttrs (old: {
                  nativeBuildInputs = old.nativeBuildInputs ++ [ self.jq ];
                  postInstall = (old.postInstall or "") + ''
                    for app in $out/opt/*/; do
                      jq --arg root "''${app}modules" \
                      '. + { disableUpdater: true, localModulesRoot: $root }' \
                      "$app/resources/build_info.json" > build_info.json
                      install -m444 build_info.json "$app/resources/build_info.json"
                    done
                  '';
                });
              };
            })
          ];

          programs.discord = {
            enable = true;
            package = (pkgs.discord.override {
              withTTS = true;
            });
          };
        };
      })
    ];

    networking.firewall = lib.mkIf any-user-has-discord-enabled {
      allowedTCPPortRanges = [
        {
          from = 443;
          to = 444;
        }
      ];

      allowedUDPPortRanges = [
        {
          from = 50000;
          to = 65535;
        }
      ];
    };
  };
}
