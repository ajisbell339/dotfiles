{ self, ... }: {
  flake.nixosModules.networking = { ... }: {
    imports = [
      self.nixosModules.networkmanager
      self.nixosModules.localsend
      self.nixosModules.vpn
      self.nixosModules.network-tools
    ];
  };

  flake.homeModules.networking = { ... }: {
    imports = [
      self.homeModules.networkmanager
    ];
  };
}
