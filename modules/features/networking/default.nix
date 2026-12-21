{ self, ... }: {
  flake.nixosModules.networking = { ... }: {
    imports = [
      self.nixosModules.networkmanager
      self.nixosModules.localsend
      self.nixosModules.vpn
    ];
  };

  flake.homeModules.networking = { ... }: {
    imports = [
      self.homeModules.networkmanager
    ];
  };
}
