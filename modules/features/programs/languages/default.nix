#{ self, ... }: 
{
  flake.homeModules.languages = { pkgs, ... }: {
    home.packages = with pkgs; [
      # Lua
      lua
      stylua
      lua-language-server
      lua54Packages.luarocks
      lua51Packages.tiktoken_core

      # nix
      nil
      nixfmt
      nixd
      alejandra

      # CSS and JSON
      vscode-langservers-extracted

      # TOML
      taplo

      # YAML
      yaml-language-server
    ];
  };
}
