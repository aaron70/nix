{...}: {
  anvil.features.ollama = {
    nixos = {
      pkgs,
      config,
      ...
    }: let
      tailscaleInterface = config.services.tailscale.interfaceName;
    in {
      services.ollama = {
        enable = true;
        package = pkgs.ollama-vulkan;
      };
      networking.firewall.interfaces.${tailscaleInterface}.allowedTCPPorts = [
        11434 # Ollama local API
      ];
    };

    variants = {
      nvidia = {
        nixos = {
          pkgs,
          config,
          ...
        }: let
          tailscaleInterface = config.services.tailscale.interfaceName;
        in {
          services.ollama = {
            enable = true;
            package = pkgs.ollama-cuda;
          };
          networking.firewall.interfaces.${tailscaleInterface}.allowedTCPPorts = [
            11434 # Ollama local API
          ];
        };
      };
    };
  };
}
