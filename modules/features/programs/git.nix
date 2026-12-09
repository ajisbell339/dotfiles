{
    flake.homeModules.git = { lib, ... }: {
      
        programs.git = {
            enable = true;
            settings = {
                user = {
                    name = lib.mkDefault "Austin Isbell";
                    email = lib.mkDefault "ajisbell339@protonmail.com";
                };
                core.editor = "nvim";
            };
        };
    };
}
