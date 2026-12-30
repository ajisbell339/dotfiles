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
        general = {
          autostart = ["noctalia"];
        };
        layout = {
          mode = "scrolling";
          gap = 2;
        };
        input = {
          keyboard = {
            layout = "us";
          };
        };
        keybinds = {
          "Mod+T" = "spawn alacritty";
          "Mod+Q" = "window-close";
          "Mod" = "spawn noctalia msg panel-toggle launcher";
        };
      };
    };
  };
}
