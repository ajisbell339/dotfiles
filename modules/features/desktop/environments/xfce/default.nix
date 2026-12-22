{self, ...}: {
  flake.nixosModules.xfce = {pkgs, dotfilesPath, ...}: {
    services.xserver = {
      enable = true;
      displayManager.lightdm = {
        enable = true;
        greeters.gtk.enable = true;
        # background = ./yor.png;
      };
      desktopManager.xfce.enable = true;
      excludePackages = with pkgs; [
        #xterm
      ];
    };
    services.displayManager.defaultSession = "xfce";

    environment.systemPackages = with pkgs; [
      git
      elementary-xfce-icon-theme
      font-manager
      gnome-disk-utility
      xclip
      xcolor
      xdo
      xdotool
      thunar-archive-plugin
      thunar-media-tags-plugin
      thunar-volman
      xfce4-whiskermenu-plugin
    ];

    programs.thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };
  };

  flake.homeModules.xfce = {pkgs, ...}: {
    imports = [
      self.homeModules.xconf
    ];
    gtk = {
      enable = true; # gtk manages UI elements
      iconTheme = {
        name = "elementary-Xfce-dark";
        package = pkgs.elementary-xfce-icon-theme;
      };
    };

    programs.gpg.enable = true; # key management
    services.gpg-agent.enable = true;
  };
}
