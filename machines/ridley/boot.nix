{ config, pkgs, ... }:

{
  config.boot = {
    consoleLogLevel = 3;
    extraModulePackages = [
      config.hardware.nvidia.package
    ];

    initrd.availableKernelModules = [
      "ahci"
      "nvme"
      "sd_mod"
      "usb_storage"
      "usbhid"
      "xhci_pci"
    ];

    kernelModules = [
      "kvm-amd"
      "nvidia_drm"
      "nvidia"
    ];

    kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-zen4;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    loader = {
      efi.canTouchEfiVariables = true;
      limine = {
        enable = true;
        extraEntries = ''
          /Windows
            protocol: efi
            path: uuid(5785f7ef-2d54-4a1b-841d-a1fbbce7f431):/EFI/Microsoft/Boot/bootmgfw.efi
        '';

        maxGenerations = 20;
        resolution = "3440x1440";
        secureBoot.enable = true;
        style.interface.resolution = "3440x1440";
      };

      timeout = 3;
    };

    plymouth.enable = true;
  };
}
