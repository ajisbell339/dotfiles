{
  flake.homeModules.neovim =
    {
      pkgs,
      config,
      dotfilesPath,
      ...
    }:
    let
      link = config.lib.file.mkOutOfStoreSymlink;
    in
    {
      home.packages = with pkgs; [
        neovim
        tree-sitter
        ripgrep
        gcc
        imagemagick
        git
        nodejs
        xdg-utils
      ];

      xdg.configFile = {
        "nvim" = {
          source = link "${dotfilesPath}/nvim";
          recursive = true;
        };
      };

      programs.yazi = {
        enable = true;
        settings = {
          mgr = {
            show_hidden = true;
            scrolloff = 8;
          };
        };
      };
    };
}
