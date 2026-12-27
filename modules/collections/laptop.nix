{self, ...}: {
  # Modules specific for laptops
  flake.nixosModules.laptop = {
    imports = [
      # Hardware
      self.nixosModules.backlight
      self.nixosModules.fingerprint
      self.nixosModules.bluetooth
      self.nixosModules.power-management

      # Programs

      # Services

    ];

    #boot.kernelParams = ["psmouse.synaptics_intertouch=0"];
  };

  flake.homeModules.laptop = {
    imports = [
      # imports here

      # Programs

      # Services

    ];

    programs.home-manager.enable = true;
  };
}
