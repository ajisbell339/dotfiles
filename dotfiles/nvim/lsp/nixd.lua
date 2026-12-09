---@type vim.lsp.Config
return {
    cmd = { 'nixd' },
    filetypes = { 'nix' },
    root_markers = { 'flake.nix', '.git' },
    settings = {
        nixd = {
            nixpkgs = {
                expr = 'import <nixpkgs> { }',
            },
            formatting = {
                command = { 'nixfmt' },
            },
            -- Optional: option completion for your own NixOS / Home Manager config.
            -- Uncomment and adjust the path and hostname once you're on NixOS.
            options = {
                nixos = {
                    expr = '(builtins.getFlake "/home/austin/dotfiles").nixosConfigurations.sandbox.options',
                },
                home_manager = {
                    expr = '(builtins.getFlake "/home/austin/dotfiles").homeConfigurations."austin@sandbox".options',
                },
            },
        },
    },
}
