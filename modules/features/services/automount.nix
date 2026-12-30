{
  flake.nixosModules.automount = {
    services.udisks2.enable = true;
  };

  flake.homeModules.automount = {
    services.udiskie = {
      enable = true;
      settings = {
        # workaround for
        # https://github.com/nix-community/home-manager/issues/632
        program_options = {
          # replace with your favorite file manager
          file_manager = "luciole";
        };
      };
    };
  };
}
