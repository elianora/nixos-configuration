{ ... }:

{
  config.fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/a18e72d1-47a0-4b91-911a-1da8cb3a80b2";
      fsType = "ext4";
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/FBD8-4577";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };
  };
}
