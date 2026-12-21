{self, ...}: {
    # Modules to import for weaker systems
    flake.nixosModules.potato = {
        imports = [
            self.nixosModules.xfce
            self.nixosModules.syncthing
	];
    };

    flake.homeModules.potato = {
        imports = [
            # imports here
            self.homeModules.xfce
        ];

        programs.home-manager.enable = true;
    };
}
