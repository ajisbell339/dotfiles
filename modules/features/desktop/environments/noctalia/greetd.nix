{inputs, ...}: {
    flake.nixosModules.greetd = {pkgs, lib, config, ...}: {
        #imports = [ inputs.noctalia-greeter.nixosModules.default ]; 

        services.displayManager.noctalia-greeter = {
            enable = true;
            passwordlessSyncUsers = [ "austin" ];
            settings = {
                hide_logo = true;
                clock = {
                    position = "top-left";
                    time_format = "%I:%M:%S %p";
                    date_format = "%a, %D";
                    date_font_size = 28;
                };
            };
        };
    };
}
