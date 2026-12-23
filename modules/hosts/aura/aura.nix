
{
  self,
  mkNixosSystem,
  ...
}: {
  flake.nixosConfigurations.aura = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      self.nixosModules.base
      self.nixosModules.workstation
      self.nixosModules.laptop
      self.nixosModules.austin
      self.nixosModules.qbittorrent

      ({pkgs, ...}: {
        home-manager.users.austin = {
          imports = [
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.workstation
            self.homeModules.laptop
            self.homeModules.neovim
          ];
        };

        networking.hostName = "aura";

        environment.systemPackages = with pkgs; [
          # example
        ];

        system.stateVersion = "26.11";
      })
    ];
  };
}
