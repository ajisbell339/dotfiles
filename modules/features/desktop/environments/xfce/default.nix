{
  self,
  ...
}:
{
  flake.nixosModules.xfce = { pkgs, ... }: {
    services.xserver = {
      enable = true;
      displayManager.lightdm.enable = true;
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
      plugins = with pkgs.xfce; [
        thunar-archive-plugin
        thunar-volman
      ];
    };

  };

  flake.homeModules.xfce = { pkgs, ... }: {
    imports = [
      self.homeModules.xconf
    ];
    gtk = {
      enable = true;
      iconTheme = {
        name = "elementary-Xfce-dark";
        package = pkgs.elementary-xfce-icon-theme;
      };
    };

    programs.gpg.enable = true;
    services.gpg-agent.enable = true;
  };
}
