{ inputs, ... }:
{
  flake.nixosModules.flatpak = {
    imports = [
      inputs.nix-flatpak.nixosModules.nix-flatpak
    ];

    services.flatpak = {
      enable = true;
      packages = [
        "com.yacreader.YACReader"
        "org.xiphos.Xiphos"
        "com.github.k4zmu2a.spacecadetpinball"
      ];
    };
  };
}
