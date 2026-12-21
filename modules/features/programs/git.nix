{
  flake.homeModules.git = { lib, ... }: {

    programs = {
      git = {
        enable = true;
        settings = {
          user = {
            name = lib.mkDefault "Austin Isbell";
            email = lib.mkDefault "ajisbell339@protonmail.com";
          };
          core.editor = "nvim";
        };
      };

      # When you install on a new machine, run `gh auth login` to connect to your GitHub account
      gh = {
        enable = true; # GitHub CLI tool
        gitCredentialHelper.enable = true;
      };

      lazygit = {
        enable = true;
        enableZshIntegration = true;
      };
    };
  };
}
