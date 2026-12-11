{ self, inputs, ... }: {
  flake.modules.nixos.base = { pkgs, ... }: {
    fonts.packages = [
      pkgs.nerd-fonts.meslo-lg
      pkgs.julia-mono
    ];
    home-manager.sharedModules = [ self.modules.homeManager.kitty ];
  };

  flake.modules.homeManager.kitty = { pkgs, ... }: {
    home.packages = [ pkgs.kitty ];
    xdg.configFile."kitty".source = ./kitty;
  };
}
