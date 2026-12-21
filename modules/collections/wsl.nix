{ self, ... }: {
  # Modules to import on WSL
  flake.nixosModules.wsl = {
    imports = [
      self.nixosModules.localsend
      self.nixosModules.home-manager
      self.nixosModules.locale
      self.nixosModules.nix
      self.nixosModules.nix-tools
      self.nixosModules.shell
    ];
  };

  flake.homeModules.wsl = {
    imports = [
      self.homeModules.cli
      self.homeModules.zsh
      self.homeModules.neovim
      self.homeModules.nix
      self.homeModules.languages
      self.homeModules.git
    ];

    programs.home-manager.enable = true;
  };
}
