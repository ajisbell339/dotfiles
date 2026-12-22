{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.noctalia = {
    imports = [
      inputs.noctalia.nixosModules.default
      self.nixosModules.greetd
    ];

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true; # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
    };
  };

  flake.homeModules.noctalia = {...}: {
    home.file.".config/noctalia/settings.toml".source = ./settings.toml;
  };
}
