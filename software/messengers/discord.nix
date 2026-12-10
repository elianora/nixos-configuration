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
