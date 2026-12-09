{self, ...}: {
    flake.homeModules.cli = {pkgs, config, ...}: {
        imports = [
            self.homeModules.fastfetch
        ];
        home.packages = with pkgs; [
            duf
            ripgrep
            unzip
            zip
            parted
            usbutils
            wget
            ncdu
        ];

        programs = {
            btop.enable = true;
            #fastfetch.enable = true;
            fzf = {
                enable = true;
                enableZshIntegration = config.programs.zsh.enable;
            };
            eza = {
                enable = true;
                enableZshIntegration = config.programs.zsh.enable;
            };
            yazi = {
                enable = true;
                settings = {
                    mgr = {
                        show_hidden = true;
                        scrolloff = 8;
                    };
                };
            };
            bat.enable = true;
            yt-dlp.enable = true;
        };
    };
}
