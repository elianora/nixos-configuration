{ ... }:

{
  config.home-manager.sharedModules = [
    ({ config, lib, ... }: {
      options.software.core.hyfetch.enable = lib.mkEnableOption "Enable hyfetch";
      config.programs.hyfetch.enable = config.software.core.hyfetch.enable;
    })
  ];
}
