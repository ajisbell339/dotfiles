{self, ...}: {
  flake.homeModules.austin = {
    imports = [
      self.homeModules.git
    ];

    webApps = [
      {
        name = "YouTube";
        url = "https://youtube.com";
        icon = ../../assets/youtube.png;
      }
      {
        name = "Nixmap";
        url = "https://vimjoyer.com/nixmap";
        icon = ../../assets/vimjoyer.webp;
      }
      {
        name = "GitHub";
        url = "https://github.com";
        icon = ../../assets/github.png;
      }
      {
        name = "YouTube Music";
        url = "https://music.youtube.com";
        icon = ../../assets/youtube-music.png;
      }
      {
        name = "MyNixOS";
        url = "https://mynixos.com";
        icon = ../../assets/mynixos.svg;
      }
      {
        name = "Syncthing";
        url = "http://127.0.0.1:8384";
        icon = ../../assets/syncthing.svg;
      }
      {
        name = "Wallhaven";
        url = "https://wallhaven.cc";
        icon = ../../assets/wallhaven.png;
      }
    ];

    home.username = "austin";
    home.homeDirectory = "/home/austin";
    home.stateVersion = "26.11";

    home.sessionVariables = {
      EDITOR = "nvim";
    };
  };
}
