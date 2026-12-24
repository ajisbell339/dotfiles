{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixyoga = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      self.nixosModules.base
      self.nixosModules.workstation
      self.nixosModules.austin
      self.nixosModules.laptop
      self.nixosModules.qbittorrent
      self.nixosModules.intel
      self.nixosModules.tailscale

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.workstation
            self.homeModules.neovim
            self.homeModules.laptop
          ];
        };

        networking.hostName = "nixyoga";

        hardware.graphics.extraPackages = with pkgs; [intel-compute-runtime];

        environment.systemPackages = with pkgs; [
          # example
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
