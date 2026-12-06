{
  inputs,
  self,
  lib,
  ...
}:
with lib; {
  anvil.features.boot = let
    common = {
      host,
      pkgs,
      config,
      ...
    }: {
      assertions = [
        {
          assertion = (host.metadata.configurationLimit or null) != null;
          message = "boot: host '${host.name or "?"}' must set `metadata.configurationLimit`.";
        }
      ];

      boot.loader.systemd-boot.configurationLimit = mkDefault host.metadata.configurationLimit;
      # Quiet boot
      boot.consoleLogLevel = 0;

      boot.kernelParams = [
        "quiet"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "udev.log_priority=3"
      ];
      boot.kernelModules = ["ddcci-backlight"];
      boot.kernelPackages = pkgs.linuxPackages_latest;
      boot.extraModulePackages = with config.boot.kernelPackages; [ddcci-driver];

      boot.plymouth.enable = true;
    };
  in {
    nixos = {host, ...}: let
      ctx = {inherit host;};
    in {
      imports = [
        (self.lib.withContext ctx common)
      ];
      config = {
        boot.loader.systemd-boot.enable = mkDefault true;
        boot.loader.efi.canTouchEfiVariables = true;
        boot.loader.timeout = 30;
      };
    };

    variants = {
      lanzaboote = {
        # Enables Secure boot, but you'll have to manage the keys
        nixos = {
          host,
          pkgs,
          ...
        }: let
          ctx = {inherit host;};
        in {
          imports = [
            inputs.lanzaboote.nixosModules.lanzaboote
            (self.lib.withContext ctx common)
          ];
          config = {
            environment.systemPackages = [pkgs.sbctl];

            # lanzaboote replaces the systemd-boot module
            boot.loader.systemd-boot.enable = lib.mkForce false;
            boot.loader.efi.canTouchEfiVariables = true;

            boot.lanzaboote = {
              enable = true;
              pkiBundle = "/var/lib/sbctl";
              autoGenerateKeys.enable = true;
              autoEnrollKeys = {
                enable = true;
                # Automatically reboot to enroll the keys in the firmware
                autoReboot = false;
              };
            };
          };
        };
      };
    };
  };
}
