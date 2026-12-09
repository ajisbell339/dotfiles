{self, inputs, ...}: {
  flake.nixosModules.niri = { pkgs, config, lib, ... }: {

    environment.systemPackages = with pkgs; [
      wl-clipboard
      xdg-desktop-portal-gtk xdg-desktop-portal-gnome
      xwayland-satellite
        kdePackages.dolphin
      grim slurp swappy wayscriber
      wl-kbptr
      wf-recorder
      brightnessctl

      adw-gtk3
      gnome-themes-extra
      papirus-icon-theme
    ];

    programs.niri.enable = true;
    security.polkit.enable = true;
    services.gnome.gnome-keyring.enable = true;

    #xdg.portal.config = {
    #  common = {
    #    default = [
    #      "gtk"
    #      "gnome"
    #    ];
    #  };
    #};

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
  };

  flake.homeModules.niri = {lib, config, pkgs, ...}: {
        # xdg.configFile."niri/config.kdl".source = ./config.kdl;
        #home.sessionVariables = {
        #    NIRI_CONFIG = "/home/austin/dotfiles/modules/features/desktop/environments/niri/config.kdl";
        #};
        home.file.".config/niri/config.kdl".source = ./config.kdl;
  };
}
