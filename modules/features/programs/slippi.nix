{
  flake.nixosModules.slippi = {inputs, ...}: {
    imports = [
      inputs.slippi.nixosModules.default
    ];

    environment.systemPackages = [
      inputs.slippi.packages.x86_64-linux.default
    ];
  };
}
