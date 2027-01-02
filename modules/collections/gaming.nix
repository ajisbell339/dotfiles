{self, ...}: {
  # Basic modules that every system should have to function
  flake.nixosModules.gaming = {pkgs, ...}: {
    imports = [
      # Programs
      self.nixosModules.slippi
      self.nixosModules.steam

      # Services
    ];

    environment.systemPackages = with pkgs; [
      # extras
    ];
  };

  flake.homeModules.gaming = {
    imports = [
      # Programs

      # Services
    ];
  };
}
