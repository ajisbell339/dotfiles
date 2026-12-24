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
      self.nixosModules.potato
      self.nixosModules.austin

      ({ pkgs, ... }: {
        home-manager.users.austin = {
          imports = [
            self.homeModules.austin
            self.homeModules.base
            self.homeModules.potato
            self.homeModules.neovim
          ];
        };

        networking.hostName = "sandbox";

        services.xserver.displayManager.lightdm.background = ../../../assets/nixoswallpaper.png;

        environment.systemPackages = with pkgs; [
          # example
        ];

        system.stateVersion = "26.05";
      })
    ];
  };
}
