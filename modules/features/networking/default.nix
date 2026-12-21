{ self, ... }: {
  flake.nixosModules.networking = { ... }: {
    imports = [
      self.nixosModules.networkmanager
      self.nixosModules.localsend
    ];
  };

  flake.homeModules.networking = { ... }: {
    imports = [
      self.homeModules.networkmanager
    ];
  };
}
