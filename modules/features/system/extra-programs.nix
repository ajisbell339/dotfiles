{self, ...}: {
  flake.nixosModules.extra-programs = {pkgs, ...}: {
    imports = [
        self.nixosModules.misc-apps
    ];
    environment.systemPackages = with pkgs; [
      # One-liners that don't need a module
      nomacs
      onlyoffice-desktopeditors
      mpv
      stremio-linux-shell
      zettlr
    ];
  };
}
