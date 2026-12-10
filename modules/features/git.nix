{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    home-manager.sharedModules = [ self.modules.homeManager.git ];
  };

  flake.modules.homeManager.git = { ... }: {
    programs.git = {
      enable = true;
      settings.init.defaultBranch = "main";
    };
    programs.gh.enable = true;
  };
}
