{
  inputs,
  self,
  mkNixosSystem,
  ...
}:
{
  flake.nixosConfigurations.wsl = mkNixosSystem {
    system = "x86_64-linux";

    modules = [
      inputs.nixos-wsl.nixosModules.default
      self.nixosModules.wsl

      (
        { pkgs, ... }:
        {
          wsl = {
            enable = true;
            defaultUser = "austin";
            startMenuLaunchers = true;
            useWindowsDriver = true;

            wslConf.interop = {
              enabled = false;
              appendWindowsPath = false;
            };
          };

          home-manager.users.austin = {
            imports = [
              self.homeModules.wsl
              self.homeModules.neovim
            ];

            programs.git.settings.user.email = "ajisbell339@protonmail.com";

            home.sessionPath = [
              "$HOME/Austin"
            ];

            home.username = "austin";
            home.homeDirectory = "/home/austin";
            home.stateVersion = "26.11";
          };

          programs.nix-ld.libraries = with pkgs; [
            libxcrypt
            libxcrypt-legacy
            stdenv.cc.cc
            zlib
            openssl
          ];

          users.users.austin = {
            isNormalUser = true;
            description = "austin";
            shell = pkgs.zsh;
            extraGroups = [
              "wheel"
              "docker"
            ];
          };

          networking.hostName = "wsl";

          system.stateVersion = "26.11";
        }
      )
    ];
  };
}
