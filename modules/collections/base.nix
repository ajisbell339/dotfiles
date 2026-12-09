{self, ...}: {
    flake.nixosModules.base = {
        imports = [
            self.nixosModules.system
            self.nixosModules.desktop
            self.nixosModules.printing
            self.nixosModules.networking
            self.nixosModules.syncthing
            self.nixosModules.localsend
        ];
    };

    flake.homeModules.base = {
        imports = [
	    self.homeModules.alacritty
        self.homeModules.kitty
	    self.homeModules.cli
	    self.homeModules.zsh
            self.homeModules.neovim
            self.homeModules.nix
            self.homeModules.networking
            self.homeModules.web-apps
            self.homeModules.languages
            self.homeModules.git
	];

        programs.home-manager.enable = true;
    };
}
