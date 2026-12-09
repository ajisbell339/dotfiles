{
    flake.nixosModules.nix = {lib, ...}: {
        nix = {
            settings = {
                trusted-users = [
                    "austin"
                ];

                experimental-features = [
                    "nix-command"
                    "flakes"
                ];

                accept-flake-config = true;
                auto-optimise-store = true;
            };

            gc = {
                automatic = true;
                dates = "daily";
                options = "delete-older-than 10d";
            };
        };

        nixpkgs.config.allowUnfree = true;
    };
}
