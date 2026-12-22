{
  nixos-raspberrypi,
  pkgs,
  ...
}:

let
  modules = import ../../modules;
in
{
  imports = [
    ./hardware-configuration.nix
    nixos-raspberrypi.lib.inject-overlays
    nixos-raspberrypi.nixosModules.trusted-nix-caches
    nixos-raspberrypi.nixosModules.raspberry-pi-5.base
    nixos-raspberrypi.nixosModules.raspberry-pi-5.bluetooth
  ]
  ++ modules.allModulesExcept [
    "auto-upgrade"
  ];

  boot.loader.raspberry-pi.bootloader = "kernel";


  # use the kernel built with nixos-raspberrypi's own nixpkgs, it's in their binary cache
  # nixpkgs 26.05 kernels lack these attributes that nixos-unstable needs
  # see https://github.com/nvmd/nixos-raspberrypi/issues/201
  # TODO: remove once develop is merged to main and/or issue is closed
  boot.kernelPackages = pkgs.linuxPackagesFor (
    nixos-raspberrypi.packages.${pkgs.stdenv.hostPlatform.system}.linuxPackages_rpi5.kernel.overrideAttrs
      (prev: {
        passthru = prev.passthru // {
          buildDTBs = true;
          target = "Image";
        };
      })
  );

  hardware.raspberry-pi.config.all.dt-overlays.disable-wifi.enable = true;

  fileSystems = {
    "/hdd" = {
      device = "/dev/disk/by-uuid/7e3592b6-314f-4c6e-a524-6682b601d444";
      fsType = "btrfs";
      options = [ "nofail" ];
    };
    "/ssd" = {
      device = "/dev/disk/by-uuid/1a566d8c-6ce7-4f87-8a5a-91ad80053fea";
      fsType = "ext4";
      options = [ "nofail" ];
    };
  };

  networking.hostName = "raspi5-doboz";

  system.stateVersion = "25.05";
}
