{...}: {
  flake.nixosModules.niri = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      wl-clipboard
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
      xwayland-satellite
      kdePackages.dolphin
      grim
      slurp
      swappy
      wayscriber
      wl-kbptr
      wf-recorder
      brightnessctl

      adw-gtk3
      gnome-themes-extra
      papirus-icon-theme
    ];

    programs.niri.enable = true;
    security.polkit.enable = true; # controls system-wide security privileges
    services.gnome.gnome-keyring.enable = true; # needed for secrets storage

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
  };

  flake.homeModules.niri = {pkgs, ...}: {
    home.file.".config/niri/config.kdl".source = ./config.kdl;

    gtk = {
      enable = true;
      font = {
        name = "JetBrains Mono";
        package = pkgs.jetbrains-mono;
      };
    };
  };
}
