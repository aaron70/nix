{lib, ...}:
with lib; {
  anvil.features.tailscale = {
    nixos = {
      host,
      user ? null,
      pkgs,
      config,
      ...
    }: let
      mainUser = host.metadata.mainUser or null;
      tailscaleInterface = config.services.tailscale.interfaceName;
    in {
      # Tailscale ships its zsh completion (_tailscale) in site-functions.
      anvil.shell.preferences.activationScripts = [
        "fpath=(${pkgs.tailscale}/share/zsh/site-functions $fpath)"
      ];

      assertions = [
        {
          assertion = user == null;
          message = "tailscale: Feature 'tailscale' must be listed under a host's `features`, not evaluated per user (user '${user.name or "?"}').";
        }
        {
          assertion = mainUser != null;
          message = "tailscale: Feature 'tailscale' requires host '${host.name or "?"}' to define `metadata.mainUser`.";
        }
      ];

      services.tailscale = {
        enable = true;
        # Opens the WireGuard UDP port (41641) on all interfaces.
        openFirewall = true;
        # Client only: no subnet routing, no exit node, no IP forwarding.
        useRoutingFeatures = "none";
        # Run `tailscale status/set/up` without sudo as the main user.
        extraSetFlags = ["--ssh"] ++ optional (mainUser != null) "--operator=${mainUser}";
      };

      # The tailnet interface is intentionally NOT trusted: every tailnet peer could
      # otherwise reach every local port. Open services explicitly, e.g.:
      networking.firewall.interfaces.${tailscaleInterface}.allowedTCPPorts = [
        # Development ports
        8080 # Memento Backend
        5000
        7000
        5173 # Memento frontend
      ];
    };
  };
}
