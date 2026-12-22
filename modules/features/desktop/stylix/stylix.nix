{inputs, ...}: {
  flake.homeModules.stylix = {pkgs, ...}: {
    imports = [
      inputs.stylix.homeModules.stylix
    ];

    stylix = {
      enable = true;
      autoEnable = false;
      image = ./kurisu.jpg;
      polarity = "dark";

      targets = {
        gtk.enable = true;
      #  xfce.enable = true;
      };
    };
  };
}
