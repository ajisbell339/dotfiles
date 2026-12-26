{self, ...}: {
  # Basic modules that every system should have to function
  flake.nixosModules.base = {pkgs, ...}: {
    imports = [
      self.nixosModules.system
      self.nixosModules.desktop
      self.nixosModules.printing
      self.nixosModules.networking
      self.nixosModules.syncthing
      self.nixosModules.automount
      self.nixosModules.adguard
    ];
    environment.systemPackages = with pkgs; [
      vlc
      mpv
      stremio-linux-shell
      dig
    ];
  };

  flake.homeModules.base = {
    imports = [
      self.homeModules.alacritty
      self.homeModules.cli
      self.homeModules.zsh
      self.homeModules.neovim
      self.homeModules.networking
      self.homeModules.web-apps
      self.homeModules.languages
      self.homeModules.git
      self.homeModules.automount
    ];

    programs = {
      home-manager.enable = true;
      firefox.enable = true;
    };
  };
}
