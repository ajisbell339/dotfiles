{
  flake.homeModules.zsh = _: {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      oh-my-zsh = {
        enable = true;
        plugins = [ "git" ];
        theme = "gnzh";
      };

      shellAliases = {
        ls = "eza -1albhM --icons --color --hyperlink --group-directories-first --no-permissions --total-size --short-nix";
        ".." = "cd ..";
        dot = "cd ~/dotfiles";
        tree = "eza -Ta --icons --color --hyperlink --group-directories-first --short-nix";
        update = "sudo nix flake update";
        nrs = "sudo nixos-rebuild switch --flake";
        rebuild = "nh os switch /home/austin/dotfiles";
        btw = "fastfetch";
        lg = "lazygit";
      };
    };
  };
}
