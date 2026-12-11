{lib, ...}:
with lib; {
  flake.declarations.desktop = {
    pkgs,
    config,
    ...
  }: {
    options = {
      modKey = mkOption {
        type = types.str;
        description = "The mod key to be used by the window manager.";
        default = "super";
      };

      modKeyAlt = mkOption {
        type = types.str;
        description = "The alternative mod key to be used by the window manager.";
        default = "alt";
      };

      terminal = mkOption {
        type = types.package;
        description = "The wrapped and configured terminal package.";
      };

      browser = mkOption {
        type = types.package;
        description = "The wrapped and configured browser package.";
      };

      desktopShell = mkOption {
        type = types.package;
        description = "The wrapped and configured desktop shell package.";
      };

      appLauncher = mkOption {
        type = types.package;
        description = "The wrapped and configured app launcher package.";
      };

      packages = mkOption {
        type = types.listOf types.package;
        description = "An list of packages to install.";
      };

      fontsConfig = mkOption {
        type = types.package;
        description = "The package with the font configurations. Export FONTCONFIG_FILE=\${fontsConfig} to apply the fonts.";
        default = pkgs.makeFontsConf {
          fontDirectories = with pkgs; [
            nerd-fonts.jetbrains-mono
          ];
        };
      };

      monitors = mkOption {
        type = types.listOf (types.submodule ({config, ...}: let
          selector = config.selector;
          _ =
            if selector.output == null && selector.make == null && selector.model == null && selector.serial == null
            then throw "Error in monitor configuration, all selectors are null, you must set at least one selector"
            else null;
        in {
          options = {
            selectors = {
              output = mkOption {
                type = types.nullOr types.str;
                default = null;
                description = "The output the monitor is connected to.";
                example = "DP-1";
              };
              make = mkOption {
                type = types.nullOr types.str;
                default = null;
                description = "The monitor manufacturer.";
                example = "HP Inc.";
              };
              model = mkOption {
                type = types.nullOr types.str;
                default = null;
                description = "The monitor model.";
                example = "HP X24ih";
              };
              serial = mkOption {
                type = types.nullOr types.str;
                default = null;
                description = "The monitor serial number.";
                example = "1CR1281MNH";
              };
            };
            primary = mkOption {
              type = types.bool;
              default = false;
            };
            width = mkOption {
              type = types.int;
              example = 1920;
            };
            height = mkOption {
              type = types.int;
              example = 1080;
            };
            refreshRate = mkOption {
              type = types.float;
              default = 60.0;
            };
            x = mkOption {
              type = types.int;
              default = 0;
            };
            y = mkOption {
              type = types.int;
              default = 0;
            };
            scale = mkOption {
              type = types.float;
              default = 1.0;
            };
            enabled = mkOption {
              type = types.bool;
              default = true;
            };
          };
        }));
        default = {};
      };

      monitorsByPriority = mkOption {
        type = types.listOf types.unspecified;
        description = "Enabled monitors, primary first.";
        default = let
          byPrimary = partition (m: m.primary) (filter (m: m.enabled) config.monitors);
        in
          byPrimary.right ++ byPrimary.wrong;
        defaultText = literalExpression "enabled monitors, primary first";
      };
    };
  };
}
