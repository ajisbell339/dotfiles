{self, ...}: {
    flake.nixosModules.potato = {
        imports = [
            self.nixosModules.xfce
            self.nixosModules.syncthing
	];
    };

    flake.homeModules.potato = {
        imports = [
            # imports here
        ];

        programs.home-manager.enable = true;
    };
}
