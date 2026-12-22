{
  flake.nixosModules.amd = {
    hardware = {
      graphics = {
        enable = true;
      };
      amdgpu = {
        opencl.enable = true;
        initrd.enable = true;
      };
    };
  };
}
