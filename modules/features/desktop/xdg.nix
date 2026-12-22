{...}: {
  # freedesktop.org, formerly X Desktop Group (XDG),
  # is a project to work on interoperability and shared base technology for
  # free-software desktop environments for the X Window System (X11)
  # and Wayland on Linux and other Unix-like operating systems.
  flake.nixosModules.xdg = {
    inputs,
    pkgs,
    ...
  }: {
    xdg = {
      portal = {
        enable = true;
        extraPortals = [
          inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
          pkgs.xdg-desktop-portal-gtk
        ];

        config = {
          common = {
            default = ["gtk"];
            "org.freedesktop.impl.portal.FileChooser" = [
              "luciole"
              "gtk"
            ];
          };
          xfce = {
            default = ["gtk"];
            "org.freedesktop.impl.portal.FileChooser" = ["gtk"];
          };
        };
      };
    };
  };
}
