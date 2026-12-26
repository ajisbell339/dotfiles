{
  flake.nixosModules.printing = { pkgs, ... }: {
    services = {
      avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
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
