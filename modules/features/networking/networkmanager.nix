{
  flake.nixosModules.networkmanager = { lib, ... }: {
    networking.hostName = lib.mkDefault "nixos";

    networking.networkmanager.enable = lib.mkDefault true;
  };

  flake.homeModules.networkmanager = { pkgs, ... }: {
    home.packages = with pkgs; [
      networkmanagerapplet
      nmgui
    ];
  };
}
