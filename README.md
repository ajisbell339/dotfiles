This is my first (and very much work-in-progress) NixOS configuration. It uses the dendritic pattern and Home Manager.

All of the code here is basically reverse-engineered from other people's configs, as I am still learning the ins and outs of the nix language.

# Adding a host

1. create a new host directory in ./modules/hosts
2. create a host config file and a blank _hardware-configuration.nix file in the new directory
3. be sure to include all the modules you want that aren't in the default collections
4. install NixOS on the new machine
5. add `nix.settings.experimental-features = [ "nix-command" "flakes" ];` to your config and rebuild
6. drop into a nix shell with `nix shell -p git`, clone the repo into ~/ and exit the shell, and cd into the dotfiles directory
7. rebuild with `sudo nixos-rebuild switch --flake .#yourNewHost`

# TODO:

[] dedicated firefox module

[] maybe look into stylix again

[] figure out some xconf quirks
