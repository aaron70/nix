{
  inputs,
  lib,
  ...
}:
with lib; {
  anvil.features.configurations = {
    features = [
      "bluetooth"
      "gc"
      "powersave"
      "theme"
      "network"
      {
        ref = "boot";
        variant = "lanzaboote";
      }
    ];
    darwin = {
      host,
      config,
      ...
    }: {
      imports = [inputs.mac-app-util.darwinModules.default];

      config = {
        nix.settings.experimental-features = "nix-command flakes";
        system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
        nixpkgs.config.allowUnfree = true;
        nixpkgs.config.allowBroken = true;

        # networking.hostName = "${host.metadata.mainUser}-${host.name}";

        system.primaryUser = host.metadata.mainUser;
        launchd.user.envVariables = {
          PATH = config.environment.systemPath;
        };

        security.pam.services.sudo_local = {
          touchIdAuth = true;
          reattach = true; # makes it work inside tmux/screen
        };

        system.defaults = {
          dock = {
            autohide = true;
            show-recents = false;
            mru-spaces = false; # don't reorder Spaces
            tilesize = 48;
            minimize-to-application = true;
          };
          finder = {
            AppleShowAllExtensions = true;
            FXPreferredViewStyle = "clmv"; # column view
            ShowPathbar = true;
            _FXShowPosixPathInTitle = true;
            FXEnableExtensionChangeWarning = false;
          };
          trackpad = {
            Clicking = true;
            TrackpadThreeFingerDrag = true;
          };
          CustomUserPreferences = {}; # escape hatch for any `defaults write` key
        };
      };
    };

    nixos = {
      config,
      host,
      ...
    }: {
      config = {
        nix.settings.experimental-features = ["nix-command" "flakes"];
        nix.settings.extra-substituters = [
          "https://noctalia.cachix.org"
          "https://pi.cachix.org"
          "https://nix-community.cachix.org"
          "https://cache.nixos-cuda.org"
          "https://cache.flox.dev"
        ];
        nix.settings.extra-trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "pi.cachix.org-1:lGeoGJaZ5ZDabuRzkcD5EBTNnDM4HJ1vqeOxlWk1Flk="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
          "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
        ];
        nixpkgs.config.allowUnfree = true;
        nixpkgs.config.allowBroken = true;
        programs.nix-ld.enable = true;

        virtualisation.vmVariant = {
          virtualisation.graphics = true;
          virtualisation.qemu.options = [
            "-device virtio-vga-gl"
            "-display gtk,gl=on"
          ];
        };

        services.printing.enable = false;

        services.pulseaudio.enable = false;
        security.rtkit.enable = true;
        services.pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
          # To use JACK applications
          # jack.enable = true;
        };

        time.timeZone = mkDefault "America/Costa_Rica";

        # Select internationalisation properties.
        i18n.defaultLocale = mkDefault "en_US.UTF-8";
        i18n.extraLocaleSettings = mkDefault {
          LC_ADDRESS = "es_CR.UTF-8";
          LC_IDENTIFICATION = "es_CR.UTF-8";
          LC_MEASUREMENT = "es_CR.UTF-8";
          LC_MONETARY = "es_CR.UTF-8";
          LC_NAME = "es_CR.UTF-8";
          LC_NUMERIC = "es_CR.UTF-8";
          LC_PAPER = "es_CR.UTF-8";
          LC_TELEPHONE = "es_CR.UTF-8";
          LC_TIME = "es_CR.UTF-8";
        };

        services.xserver.xkb = {
          layout = "us";
          variant = "";
          options = "compose:ralt";
        };
        environment.variables = {
          # GTK_IM_MODULE = "xim";
          # QT_IM_MODULE = "xim";
        };

        security.polkit.enable = true;
        security.polkit.enablePkexecWrapper = true;
        # environment.systemPackages = [pkgs.polkit_gnome]; NOTE: Using the built-in noctalia polkit-agent
        services.fprintd.enable = true;

        services.gnome.gnome-keyring.enable = true;
        security.pam.services.greetd.enableGnomeKeyring = true;

        services.logind.settings.Login = {
          HandleLidSwitch = "suspend"; # Lid Closed
          HandleLidSwitchExternalPower = "suspend"; # Lid Closed while connected to power
          HandleLidSwitchDocked = "ignore"; # Lic Closed while connected to another screens
        };
        # one of "ignore", "poweroff", "reboot", "halt", "kexec", "suspend", "hibernate", "hybrid-sleep", "suspend-then-hibernate", "lock"

        # Faster rebuilding
        documentation = {
          enable = true;
          doc.enable = false;
          man.enable = true;
          dev.enable = false;
          info.enable = false;
          nixos.enable = false;
        };

        system.stateVersion = host.stateVersion;
      };
    };
  };
}
