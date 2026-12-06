{ ... }: {
  anvil.features.flake = {
    features = ["sops"];
    nixos = { config, ... }: {
      nix.extraOptions = ''
        !include ${config.sops.secrets.nix-access-tokens.path}
      '';
    };
  };
}
