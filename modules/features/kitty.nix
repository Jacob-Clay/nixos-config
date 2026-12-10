{ self, inputs, ... }: {
  flake.module.nixos.base = { pkgs, ... }: {
    fonts.packages = [ pkgs.nerd-fonts.meslo-lg pkgs.julia-mono ];
    home-manager.sharedModules = [ self.moddules.homeManager.kitty ];
  };

  flake.modules.homeManager.kitty = { pkgs, ... }: {
    home.packages = [ pkgs.kitty ];
    xdg.configFile."kitty".source = ./kitty;
  };
}
