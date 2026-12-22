{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    programs.nix-ld.enable = true;
    home-manager.sharedModules = [ self.modules.homeManager.python ];
  };

  flake.modules.homeManager.python = { pkgs, ... }: {
    home.packages = [ pkgs.uv ];
  };
}
