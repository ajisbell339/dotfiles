{
  flake.nixosModules.power-management =
    { pkgs, ... }:
    {
      powerManagement.enable = true;

      services = {
      #  tlp = {
      #    enable = true;
      #  };
        power-profiles-daemon.enable = true;
        upower.enable = true;
      };

      environment.systemPackages = with pkgs; [
        acpi
      ];
    };
}
