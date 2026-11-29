{...}: {
  anvil.features.ollama = {
    nixos = {pkgs, ...}: {
      services.ollama = {
        enable = true;
        package = pkgs.ollama-vulkan;
      };
      networking.firewall.interfaces.tailscale0.allowedTCPPorts = [
        11434 # Ollama local API
      ];
    };

    variants = {
      nvidia = {
        nixos = {pkgs, ...}: {
          services.ollama = {
            enable = true;
            package = pkgs.ollama-cuda;
          };
          networking.firewall.interfaces.tailscale0.allowedTCPPorts = [
            11434 # Ollama local API
          ];
        };
      };
    };
  };
}
