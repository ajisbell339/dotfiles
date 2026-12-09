{
  flake.homeModules.test = { pkgs, ... }: {
    home.packages = with pkgs; [
      hello
    ];
  };
}
