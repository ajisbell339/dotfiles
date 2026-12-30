{
  flake.nixosModules.printing = {pkgs, ...}: {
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
          brlaser
          brgenml1lpr
          brgenml1cupswrapper
          gutenprint
          gutenprintBin
          hplip
          epson-escpr
          epson-escpr2
        ];
      };

      ipp-usb.enable = true;
    };

    hardware = {
        sane = {
            enable = true;
            brscan4.enable = true;
        };
    };

    environment.systemPackages = with pkgs; [
      system-config-printer
    ];
  };
}
