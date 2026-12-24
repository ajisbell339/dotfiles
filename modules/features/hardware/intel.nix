{
  flake.nixosModules.intel = {pkgs, ...}: {
    hardware = {
      graphics = {
        enable = true;
        extraPackages = with pkgs; [
          intel-media-driver
          vpl-gpu-rt
          # add `intel-compute-runtime` to host config if it has 12th gen or newer CPU
          # add `intel-compute-runtime-legacy1` if CPU is older than 12th gen
        ];
      };
      cpu.intel.updateMicrocode = true;
    };

    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
    };
  };
}
