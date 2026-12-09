{self, pkgs, mkNixosSystem, ...}: {
    flake.nixosConfigurations.yoga = mkNixosSystem {
        system = "x86_64-linux";

        modules = [
            ./_hardware-configuration.nix
            self.nixosModules.base
            self.nixosModules.workstation
            self.nixosModules.austin
            self.nixosModules.laptop
            
            ({ pkgs, ... }: {
                home-manager.users.austin = { config, ... }: {
                    imports = [
                        self.homeModules.austin
                        self.homeModules.base
                        self.homeModules.workstation
                        self.homeModules.neovim
                        self.homeModules.laptop
                    ];
                };

                networking.hostName = "yoga";

                environment.systemPackages = with pkgs; [
                    # example
                ];

                system.stateVersion = "26.05";
            })
        ];
    };
}
