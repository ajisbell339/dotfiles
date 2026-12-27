{self, ...}: {
  # Modules to import for moderately powerful systems
  flake.nixosModules.workstation = {
    imports = [
      # Environment-specific
      self.nixosModules.noctalia
      self.nixosModules.niri
      self.nixosModules.luciole

      # Programs
      self.nixosModules.qbittorrent

      # Services
    ];
  };

  flake.homeModules.workstation = {
    imports = [
      # Environment-specific
      self.homeModules.niri
      self.homeModules.noctalia
      self.homeModules.luciole

      # Programs
      self.homeModules.freeshow

      # Services
    ];

    programs.home-manager.enable = true;
  };
}
