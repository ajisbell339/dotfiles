{
  flake.nixosModules.syncthing = {
    services.syncthing = {
      enable = true;
      user = "austin";
      group = "users";
      dataDir = "/home/austin/.local.state/syncthing";
      configDir = "/home/austin/.config/syncthing";
      openDefaultPorts = true; # GUI port: 8384
      overrideDevices = false;
      overrideFolders = false;
    };

    networking.firewall.allowedTCPPorts = [8384 22000];
    networking.firewall.allowedUDPPorts = [22000 21027];
  };
}
