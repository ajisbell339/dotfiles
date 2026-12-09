{self, ...}: {
    flake.nixosModules.potato = {
        imports = [
            # self.nixosModules.<whatever module you want>
	];
    };

    flake.homeModules.potato = {
        imports = [
            # self.homeModules.<whatever modules you want>
        ];

        programs.home-manager.enable = true;
    };
}
