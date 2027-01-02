{
  flake.nixosModules.misc-apps = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      pipes
      cmatrix
      cowsay
      starfetch
      fetch
      cbonsai
    ];
  };
}
