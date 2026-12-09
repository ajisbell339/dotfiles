{
  self,
  mkNixosSystem,
  ...
}:
{
  flake.nixosConfigurations.sandbox = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      ./_hardware-configuration.nix
      self.nixosModules.base
      self.nixosModules.workstation
      self.nixosModules.austin

      ({ pkgs, ... }: {
        home-manager.users.austin = {
          imports = [
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.workstation
            self.homeModules.neovim
          ];
        };

        networking.hostName = "sandbox";

        environment.systemPackages = with pkgs; [
          # example
        ];

        system.stateVersion = "26.05";
      })
    ];
  };
}
