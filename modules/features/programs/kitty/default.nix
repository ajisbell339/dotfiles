
{ ... }: {
  flake.homeModules.kitty =
    {
      pkgs,
      ...
    }:
    {
      programs.kitty = {
        enable = true;
        settings = {
          background_opacity = 0.95;
          background_blur = 1;
          font_family = "JetBrains Mono Nerd Font";
        };
      };

      #home.sessionVariables.TERMINAL = "kitty";

      home.packages = with pkgs; [
        hello
        nerd-fonts.jetbrains-mono
        nerd-fonts.iosevka
      ];
    };
}
