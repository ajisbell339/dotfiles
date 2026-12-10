{
  flake.homeModules.xconf =
    { ... }:
    {
      xfconf.enable = true;

      xfconf.settings = {
        keyboards = {
            "Default/KeyRepeat/Delay" = 200;
            "Default/KeyRepeat/Rate" = 35;
            "Default/Numlock" = true;
        };
        pointers = {
            "SynPS2_SynapticsTouchPad/ReverseScrolling" = true;
        };
        xfce4-desktop = {
            "desktop-icons/style" = 0;
        };
        xfce4-keyboard-shortcuts = {
            "commands/custom/<Super>d" = "xfce4-appfinder";
            "commands/custom/<Super>e" = "thunar";
            "commands/custom/<Super>t" = "alacritty";
            "xfwm4/custom/<Shift><Super>exclam" = "move_window_workspace_1_key";
            "xfwm4/custom/<Shift><Super>at" = "move_window_workspace_2_key";
            "xfwm4/custom/<Shift><Super>numbersign" = "move_window_workspace_3_key";
            "xfwm4/custom/<Shift><Super>dollar" = "move_window_workspace_4_key";
            "xfwm4/custom/<Shift><Super>percent" = "move_window_workspace_5_key";
            "xfwm4/custom/<Super>1" = "workspace_1_key";
            "xfwm4/custom/<Super>2" = "workspace_2_key";
            "xfwm4/custom/<Super>3" = "workspace_3_key";
            "xfwm4/custom/<Super>4" = "workspace_4_key";
            "xfwm4/custom/<Super>5" = "workspace_5_key";
            "xfwm4/custom/<Shift><Super>h" = "move_window_prev_workspace_key";
            "xfwm4/custom/<Shift><Super>l" = "move_window_next_workspace_key";
            "xfwm4/custom/<Shift><Super>j" = "lower_window_key";
            "xfwm4/custom/<Super>h" = "prev_workspace_key";
            "xfwm4/custom/<Super>l" = "next_workspace_key";
            "xfce/custom/<Super>f" = "maximize_window_key";
            "xfwm4/custom/<Super>q" = "close_window_key";
        };
        xfce4-panel = {
            "panels" = "[1]";
            "panels/dark-mode" = true;
            "panels/panel-1/icon-size" = 21;
            "panels/panel-1/plugin-ids" = "[11,15,4,9,12,13,14,2,3,8,7]";
            "panels/panel-1/position" = "p=8;x=683;y=751";
            "panels/panel-1/position-locked" = true;
            "panels/panel-1/size" = 31;
            "plugins/plugin-11" = "whiskermenu";
            "plugins/plugin-12" = "launcher";
            "plugins/plugin-12/items" = "[17968755531.desktop]";
            "plugins/plugin-13" = "launcher";
            "plugins/plugin-13/items" = "[17968755712.desktop]";
            # left off here, will pick back up later
            # xfconf-query -c xfce4-panel -lv
        };
        xfce4-power-manager = {};
        xfce4-session = {};
        xfce4-settings-manager = {};
        xsettings = {
          "Net/ThemeName" = "Adwaita-dark";
          "Net/IconThemeName" = "elementary-xfce-dark";
          "Gtk/DecorationLayout" = "icon,menu:minimize,maximize,close";
          "Gtk/FontName" = "JetBrainsMono Nerd Font 10";
          "Gtk/MonospaceFontName" = "JetBrainsMono Nerd Font Mono 10";
        };

        xfwm4 = {
          "general/theme" = "Default";
          "general/workspace_count" = 4;
        };
      };
    };
}
