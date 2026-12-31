{
  flake.nixosModules.umbriel = {inputs, ...}: {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    programs.umbriel.enable = true;
  };

  flake.homeModules.umbriel = {inputs, ...}: {
    imports = [
      inputs.umbriel.homeModules.default
    ];
    programs.umbriel = {
      enable = true;
      settings = {
        include.files = [
          "/home/austin/dotfiles/modules/features/desktop/environments/umbriel/general.toml"
          "/home/austin/dotfiles/modules/features/desktop/environments/umbriel/appearance.toml"
          "/home/austin/dotfiles/modules/features/desktop/environments/umbriel/input.toml"
          "/home/austin/dotfiles/modules/features/desktop/environments/umbriel/keybinds.toml"
          "/home/austin/dotfiles/modules/features/desktop/environments/umbriel/layout.toml"
          "/home/austin/dotfiles/modules/features/desktop/environments/umbriel/rules.toml"
        ];
      };
    };
  };
}
