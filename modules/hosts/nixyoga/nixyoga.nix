{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixyoga = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      # Collections
      self.nixosModules.base
      self.nixosModules.workstation
      self.nixosModules.laptop
      self.nixosModules.gaming

      # User
      self.nixosModules.austin

      # Hardware
      self.nixosModules.intel

      # Programs
      self.nixosModules.qbittorrent
      self.nixosModules.tailscale
      self.nixosModules.extra-programs

      # Services

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            # Collections
            self.homeModules.base
            self.homeModules.workstation
            self.homeModules.laptop

            # Home Manager configuration
            self.homeModules.austin

            # Programs
            self.homeModules.neovim
            self.homeModules.rofi

            # Services
          ];
        };

        networking.hostName = "nixyoga";

        # 12th gen or later Intel chips, if older use `intel-compute-runtime-legacy1`
        hardware.graphics.extraPackages = with pkgs; [intel-compute-runtime];

        environment.systemPackages = with pkgs; [
          # Packages that only this host should have
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
