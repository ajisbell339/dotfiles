{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.nixnuc = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      self.nixosModules.base
      self.nixosModules.workstation
      self.nixosModules.austin
      self.nixosModules.qbittorrent
      self.nixosModules.intel
      self.nixosModules.tailscale
      self.nixosModules.extra-programs

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.workstation
            self.homeModules.neovim
          ];
        };

        networking.hostName = "nixnuc";

        hardware.graphics.extraPackages = with pkgs; [intel-compute-runtime];

        environment.systemPackages = with pkgs; [
          # example
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
