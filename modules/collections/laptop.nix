{self, ...}: {
    # Modules specific for laptops
    flake.nixosModules.laptop = {
        imports = [
            self.nixosModules.backlight
            self.nixosModules.fingerprint
            self.nixosModules.bluetooth
            self.nixosModules.power-management
	];
    };

    flake.homeModules.laptop = {
        imports = [
            # imports here
        ];

        programs.home-manager.enable = true;
    };
}
