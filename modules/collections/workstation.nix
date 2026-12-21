{ self, ... }: {
  # Modules to import for moderately powerful systems
  flake.nixosModules.workstation = {
    imports = [
      self.nixosModules.noctalia
      self.nixosModules.niri
      self.nixosModules.luciole
      self.nixosModules.qbittorrent
    ];
  };

  flake.homeModules.workstation = {
    imports = [
      self.homeModules.niri
      self.homeModules.noctalia
      self.homeModules.luciole
    ];

    programs.home-manager.enable = true;
  };
}
