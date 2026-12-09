{
  flake.nixosModules.css = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vscode-css-languageserver
    ];
  };
}
