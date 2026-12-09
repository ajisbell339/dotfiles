{self, ...}: {
    flake.nixosModules.austin = {pkgs, ...}: {
        users.users.austin = {
            isNormalUser = true;
            description = "Austin";
            shell = pkgs.zsh;
            extraGroups = [
                "wheel"
                "networkmanager"
            ];
        };
    };
}
