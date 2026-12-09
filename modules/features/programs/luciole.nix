{inputs, ...}: {
    flake.nixosModules.luciole = {
        imports = [ inputs.luciole.nixosModules.default ];

        programs.luciole.enable = true;
        services.gvfs.enable = true;
        services.avahi.enable = true;
    };

    flake.homeModules.luciole = {
        imports = [ inputs.luciole.homeModules.default ];

        programs.luciole = {
            enable = true;
            settings = {
                browser = {
                    view_mode = "list";
                    show_hidden = true;
                    directories_first = true;
                    hidden_last = true;
                    expandable_folders = true;
                    background_opacity = 0.95;
                    corner_radius_scale = 0;
                };
            };
        };
    };
}
