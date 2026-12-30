{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixpad = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      # Collections
      self.nixosModules.base
      self.nixosModules.potato
      self.nixosModules.laptop

      # User
      self.nixosModules.austin

      # Programs
      self.nixosModules.qbittorrent

      # Services

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            # Collections
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.potato
            self.homeModules.laptop

            # Programs
            self.homeModules.neovim

            # Services
          ];
        };

        networking.hostName = "nixpad";

        # For potato systems only
        services.xserver.displayManager.lightdm.background = ../../../assets/nixoswallpaper.png;

        environment.systemPackages = with pkgs; [
          # Packages that only this host should have
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
