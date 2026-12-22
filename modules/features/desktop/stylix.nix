{inputs, ...}: {
    flake.homeModules.stylix = {pkgs, ...}: {
        imports = [
            inputs.stylix.homeModules.stylix
        ];

        stylix = {
            enable = true;
            autoEnable = true;
            polarity = "dark";
        };
    };
}
