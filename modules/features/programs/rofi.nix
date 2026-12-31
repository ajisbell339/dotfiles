{
  flake.homeModules.rofi = {
    config,
    dotfilesPath,
    ...
  }: let
    link = config.lib.file.mkOutOfStoreSymlink;
  in {
    programs.rofi = {
      enable = true;
    };

    xdg.configFile = {
      "rofi" = {
        source = link "${dotfilesPath}/rofi";
        recursive = true;
      };
    };
  };
}
