{ self, ... }: {
  flake.homeModules.cli = { pkgs, config, ... }: {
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
      btop.enable = true; # system monitor
      fzf = {
        enable = true; # fuzzy finder
        enableZshIntegration = config.programs.zsh.enable;
      };
      eza = {
        enable = true; # better ls
        enableZshIntegration = config.programs.zsh.enable;
      };
      yazi = {
        enable = true; # TUI file manager
        settings = {
          mgr = {
            show_hidden = true;
            scrolloff = 8;
          };
        };
      };
      bat.enable = true; # better cat
      yt-dlp.enable = true; # video downloader
    };
  };
}
