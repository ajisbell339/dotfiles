{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixpad = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      self.nixosModules.base
      self.nixosModules.potato
      self.nixosModules.laptop
      self.nixosModules.austin
      self.nixosModules.qbittorrent

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.potato
            self.homeModules.laptop
            self.homeModules.neovim
          ];
        };

        networking.hostName = "nixpad";

        services.xserver.displayManager.lightdm.background = ../../../assets/nixoswallpaper.png;

        environment.systemPackages = with pkgs; [
          # example
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
