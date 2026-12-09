{self, ...}: {
    flake.nixosModules.desktop = {
        imports = [
            self.nixosModules.audio
            self.nixosModules.fonts
            self.nixosModules.xdg
        ];
    };
}
