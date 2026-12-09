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
          window = {
            opacity = 0.95;
            dynamic_title = false;
            padding.x = 10;
            padding.y = 10;
            dynamic_padding = true;
            title = "Hello, world!";
          };
          font.normal.family = "JetBrains Mono Nerd Font";
          colors.transparent_background_colors = true;
        };
      };

      home.sessionVariables.TERMINAL = "alacritty";

      home.packages = with pkgs; [
        hello
        nerd-fonts.jetbrains-mono
        nerd-fonts.iosevka
      ];

      #home.file.".config/alacritty/alacritty.toml".source = ./alacritty.toml;
    };
}
