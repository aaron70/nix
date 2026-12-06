{
  inputs,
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

      boot = {
        # Quiet boot
        consoleLogLevel = 0;

        kernelParams = [
          "quiet"
          "loglevel=3"
          "rd.systemd.show_status=false"
          "rd.udev.log_level=3"
          "udev.log_priority=3"
        ];
        kernelModules = ["ddcci-backlight"];
        kernelPackages = pkgs.linuxPackages_latest;
        extraModulePackages = with config.boot.kernelPackages; [ddcci-driver];

        plymouth.enable = true;
      };
    };
  in {
    nixos = {host, ...}: {
      imports = [
        common
      ];
      config = {
        boot.loader.systemd-boot = {
          enable = mkDefault true;
          configurationLimit = mkDefault host.metadata.configurationLimit;
        };
        boot.loader.efi.canTouchEfiVariables = true;
        boot.loader.timeout = 30;
      };
    };

    variants = {
      lanzaboote = {pkgs, ...}: {
        # Enables Secure boot, but you'll have to manage the keys
        imports = [
          inputs.lanzaboote.nixosModules.lanzaboote
          common
        ];
        config = {
          environment.systemPackages = [pkgs.sbctl];

          # lanzaboote replaces the systemd-boot module
          boot.loader.systemd-boot.enable = lib.mkForce false;
          boot.loader.efi.canTouchEfiVariables = true;

          boot.lanzaboote = {
            enable = true;
            pkiBundle = "/var/lib/sbctl";
          };
        };
      };
    };
  };
}
