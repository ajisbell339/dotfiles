{
    description = "Basic dendritic flake";

    inputs = {
        nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

        flake-parts.url = "github:hercules-ci/flake-parts";
        import-tree.url = "github:vic/import-tree";

        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        noctalia = {
            url = "github:noctalia-dev/noctalia";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        noctalia-greeter = {
            url = "github:noctalia-dev/noctalia-greeter";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        luciole = {
            url = "github:noctalia-dev/luciole";
            inputs.nixpkgs.follows = "nixpkgs";
        };
  

        nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    };

    outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);
}
