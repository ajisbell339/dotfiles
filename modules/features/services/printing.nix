{
  flake.nixosModules.printing = { pkgs, ... }: {
    services = {
      printing = {
        enable = true;
        drivers = with pkgs; [
          cups-filters
          cups-browsed
        ];
      };

      ipp-usb.enable = true;
    };

    environment.systemPackages = with pkgs; [
      system-config-printer
    ];
  };
}
