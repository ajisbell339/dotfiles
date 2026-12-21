{
  flake.nixosModules.misc-apps = {pkgs, ...}:  {
    environment.systemPackages = with pkgs; [
      vlc
      mpv
      pipes
      cmatrix
      cowsay
      starfetch
      fetch
    ];
  };
}
