{self, ...}: {
  flake.nixosModules.system = {pkgs, ...}: {
    imports = [
      self.nixosModules.appimage
      self.nixosModules.boot
      self.nixosModules.flatpak
      self.nixosModules.home-manager
      self.nixosModules.locale
      self.nixosModules.nix-tools
      self.nixosModules.nix
      self.nixosModules.shell
    ];

    environment.systemPackages = with pkgs; [
      # One-liners that don't need a module
      vlc
      tldr
    ];
  };
}
