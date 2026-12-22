{
  flake.nixosModules.nix = {...}: {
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
    };

    nixpkgs.config.allowUnfree = true;
  };
}
