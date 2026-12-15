{ config, lib, ... }:

{
  config.programs.plasma.shortcuts = lib.mkIf config.software.desktop-environments.plasma.enable {
    discord.discord-push-to-talk = "F24";
    kwin."Window Maximize" = "Meta+Up";
    kwin."Window Maximize Vertical" = "Meta+Down";
  };
}
