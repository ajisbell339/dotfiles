{
  flake.homeModules.freeshow =
    { pkgs, ... }:
    let
      pname = "freeshow";
      version = "1.6.8"; # take this from the releases page

      src = pkgs.fetchurl {
        # Copy the exact asset URL from the release (right-click the x86_64 .AppImage)
        url = "https://github.com/ChurchApps/FreeShow/releases/download/v1.6.8/FreeShow-1.6.8-x86_64.AppImage";
        hash = "sha256-f4KAacsbVjr3m3lqdP5Kac5Wv0P3AL7MK8G3rkrpyt4="; # replace after the first build or with prefetch (see below)
      };

      freeshow = pkgs.appimageTools.wrapType2 {
        inherit pname version src;
      };
    in
    {
      home.packages = [ freeshow ];
    };
}
