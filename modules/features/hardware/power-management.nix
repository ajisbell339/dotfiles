{
  flake.nixosModules.power-management =
    { pkgs, ... }:
    {
      powerManagement.enable = true;

      services = {
        power-profiles-daemon.enable = true;
        upower.enable = true;
      };

      environment.systemPackages = with pkgs; [
        acpi
      ];
    };
}
