{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    programs.command-not-found.enable = false;
    home-manager.sharedModules = [ self.modules.homeManager.nix-index ];
  };

  flake.modules.homeManager.nix-index = { ... }: {
    imports = [ inputs.nix-index-database.homeModules.default ];
    programs.nix-index-database.comma.enable = true;
  };
}
