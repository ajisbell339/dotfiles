{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixace = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      # Collections
      self.nixosModules.base
      self.nixosModules.workstation
      self.nixosModules.gaming

      # User
      self.nixosModules.austin

      # Hardware
      self.nixosModules.amd

      # Programs
      self.nixosModules.qbittorrent
      self.nixosModules.tailscale
      self.nixosModules.extra-programs

      # Services

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            # Collections
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.workstation

            # Programs
            self.homeModules.neovim

            # Services
          ];
        };

        networking.hostName = "nixace";

        environment.systemPackages = with pkgs; [
          # Packages that only this host should have
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
