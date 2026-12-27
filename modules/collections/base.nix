{self, ...}: {
  # Basic modules that every system should have to function
  flake.nixosModules.base = {pkgs, ...}: {
    imports = [
      self.nixosModules.system
      self.nixosModules.desktop
      self.nixosModules.networking

      # Programs

      # Services
      self.nixosModules.printing
      self.nixosModules.automount
      self.nixosModules.syncthing
      self.nixosModules.adguard
    ];

    environment.systemPackages = with pkgs; [
      # extras
    ];
  };

  flake.homeModules.base = {
    imports = [
      self.homeModules.networking
      self.homeModules.languages
      self.homeModules.git

      # Programs
      self.homeModules.alacritty
      self.homeModules.cli
      self.homeModules.zsh
      self.homeModules.neovim
      self.homeModules.web-apps

      # Services
      self.homeModules.automount
    ];

    programs = {
      home-manager.enable = true;
      firefox.enable = true;
    };
  };
}
