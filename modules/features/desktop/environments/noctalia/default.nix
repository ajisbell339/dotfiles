{ self, inputs, ... }: {
    flake.nixosModules.noctalia = {
        imports = [
            inputs.noctalia.nixosModules.default
            self.nixosModules.greetd
        ];

        programs.noctalia = {
            enable = true;

            # Enables NetworkManager, Bluetooth, UPower, and a power profile service.
            recommendedServices.enable = true;
        };
    };

    flake.homeModules.noctalia = {lib, config, ...}: {
            home.file.".config/noctalia/settings.toml".source = ./settings.toml;
    };
}
