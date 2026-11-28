{
  inputs,
  self,
  ...
}: {
  anvil.programs.rex = {
    nixos = {user, ...}: {
      imports = [
        inputs.rex.nixosModules.default
        (self.lib.withUserConfig user {
          extraGroups = ["rex"];
        })
      ];
      services.rex.enable = true;
    };
  };
}
