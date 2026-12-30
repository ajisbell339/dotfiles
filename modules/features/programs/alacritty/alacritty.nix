{ ... }: {
  flake.homeModules.alacritty =
    {
      pkgs,
      ...
    }:
    {
      programs.alacritty = {
        enable = true;
        settings = {
          general.import = [ "~/.config/alacritty/themes/noctalia.toml" ];
          window = {
            opacity = 0.95;
            dynamic_title = false;
            padding.x = 10;
            padding.y = 10;
            dynamic_padding = true;
          };
          font.normal.family = "JetBrains Mono Nerd Font";
          colors.transparent_background_colors = true;
        };
      };

      home.sessionVariables.TERMINAL = "alacritty";

      home.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
      ];
    };
}
