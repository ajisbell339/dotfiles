My NixOS config used by all my machines. It uses the dendritic pattern and Home Manager.

All of the code here is basically reverse-engineered from other people's configs, as I am still learning the ins and outs of the nix language.

# Adding a host

1. create a new host directory in ./modules/hosts
2. create a host config file and a blank _hardware-configuration.nix file in the new directory
3. be sure to include all the modules you want that aren't in the default collections
4. install NixOS on the new machine
5. add `nix.settings.experimental-features = [ "nix-command" "flakes" ];`to your config and `git` to environment packages and rebuild
6. clone this repo into your home directory 
7. copy the contents of /etc/nixos/hardware-configuration.nix to the blank hardware config you created earlier for the new host 
8. rebuild with `sudo nixos-rebuild switch --flake .#yourNewHost`

# TODO:

- [ ] dedicated firefox module

- [ ] maybe look into stylix again

- [ ] figure out some xconf quirks
