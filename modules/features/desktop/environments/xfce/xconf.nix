{
  flake.homeModules.xconf =
    { ... }:
    {
      xfconf.enable = true;

      # xfconf-query -l
      xfconf.settings = {
        keyboards = {
          "Default/KeyRepeat/Delay" = 200;
          "Default/KeyRepeat/Rate" = 35;
          "Default/Numlock" = true;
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
          "plugins/plugin-4/numbering" = false;
          "plugins/plugin-4/miniature-view" = false;
        };
        xfce4-power-manager = {
          "xfce4-power-manager/inactivity-on-battery" = 20;
        };
        xfce4-screensaver = {
          "saver/enabled" = false;
          "saver/mode" = 0;
        };
        xsettings = {
          "Net/ThemeName" = "Adwaita-dark";
          "Net/IconThemeName" = "elementary-xfce-dark";
          "Gtk/DecorationLayout" = "icon,menu:minimize,maximize,close";
          "Gtk/FontName" = "JetBrainsMono Nerd Font 10";
          "Gtk/MonospaceFontName" = "JetBrainsMono Nerd Font Mono 10";
        };

        xfwm4 = {
          "general/borderless_maximize" = true;
          "general/theme" = "Default";
          "general/workspace_count" = 5;
          "general/workspace_names" = [
            "1"
            "2"
            "3"
            "4"
            "5"
          ];
        };
      };
    };
}
