{lib, ...}:
with lib; {
  anvil.features.flatpak = {
    nixos = {
      user,
      pkgs,
      ...
    }: {
      services.flatpak.enable = true;
      xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      };
    };
  };
}
