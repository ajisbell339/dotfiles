{
  flake.nixosModules.nix-tools = { pkgs, ... }: {
    programs = {
      nh = {
        enable = true; # nix command helper
        flake = "/home/austin/dotfiles";
        clean.enable = true;
        clean.extraArgs = "--keep-since 4d --keep 3";
      };

      nix-ld.enable = true; # Run unpatched dynamic binaries on NixOS.

      direnv = {
        enable = true; # shell extension, can load/unload environment variables depending on the current directory
        nix-direnv.enable = true;
        enableZshIntegration = true;
      };
    };

    environment.systemPackages = with pkgs; [
      nix-tree # Interactively browse Nix store paths dependencies
    ];

    services.gvfs.enable = true; # virtual filesystem support
  };
}
