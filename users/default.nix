{ config, inputs, lib, ... }:

let
  user-configs = map (user: {
    name = user;
    value = ({ inputs, lib, osConfig, ... }: {
      imports = [
        inputs.flatpaks.homeModules.default
        inputs.prismix.homeModules.default
        inputs.reaper-flake.homeModules.reaper
        inputs.sops-nix.homeManagerModules.sops
        ./${user}
      ];

      options = {
        display-name = lib.mkOption {
          description = "The display name of the user";
          type = lib.types.str;
        };

        service-user = lib.mkEnableOption "Whether the user is a service user";
        ssh-authorized-keys = lib.mkOption {
          default = [];
          description = "The SSH authorized keys for remote connections to this user";
          type = with lib.types; listOf str;
        };

        sudoer = lib.mkOption {
          default = true;
          description = "Whether to add the user to the sudoers group";
          type = lib.types.bool;
        };
      };

      config = {
        sops = lib.mkIf (builtins.pathExists ./${user}/secrets.yaml) {
          age.keyFile = "/home/${user}/.config/sops/age/keys.txt";
          defaultSopsFile = ./${user}/secrets.yaml;
        };

        nixpkgs = {
          config = lib.mapAttrs (n: v: lib.mkDefault v) osConfig.nixpkgs.config;
          overlays = lib.mkOrder 900 osConfig.nixpkgs.overlays;
        };

        # This value determines the home Manager release that your
        # configuration is compatible with. This helps avoid breakage
        # when a new home Manager release introduces backwards
        # incompatible changes.
        #
        # You can update home Manager without changing this value. See
        # the home Manager release notes for a list of state version
        # changes in each release.
        home.stateVersion = "26.05";
      };
    });
  }) users;

  users = [
    "elianora"
  ] ++ (lib.optional (config.system-type == "server") "podman");
in
{
  config.home-manager = {
    backupFileExtension = "hm-backup-${toString inputs.self.lastModifiedDate}";
    extraSpecialArgs = { inherit inputs; };
    sharedModules = [ inputs.plasma-manager.homeModules.plasma-manager ];
    useGlobalPkgs = false;
    useUserPackages = true;
    users = builtins.listToAttrs user-configs;
  };
}
