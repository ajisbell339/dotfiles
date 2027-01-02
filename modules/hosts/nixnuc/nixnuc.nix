{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixnuc = mkNixosSystem {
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
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.workstation

            # Programs
            self.homeModules.neovim

            # Services
          ];
        };

        networking.hostName = "nixnuc";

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
