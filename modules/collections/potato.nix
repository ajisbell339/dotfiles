{self, ...}: {
  # Modules to import for weaker systems
  flake.nixosModules.potato = {
    imports = [
      # Environment-specific
      self.nixosModules.xfce

      # Programs

      # Services
      self.nixosModules.syncthing
    ];
  };

  flake.homeModules.potato = {
    imports = [
      # Environment-specific
      self.homeModules.xfce

      # Programs

      # Services

    ];

    programs.home-manager.enable = true;
  };
}
