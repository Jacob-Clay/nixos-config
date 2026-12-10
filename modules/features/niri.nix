{self, inputs, ...}: {
  flake.modules.nixos.niri = { pkgs, ... }: {
    programs.niri.enable = true;
    environment.systemPackages = [ pkgs.xwayland-satellite ];
    home-manager.sharedModules = [ self.modules.homeManager.niri ];
  };

  flake.modules.homeManager.niri = { pkgs, ... }: {
    home.packages = [ pkgs.kanshi pkgs.wl-clipboard ];
    xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;
    xdg.configFile."niri/cfg".source = ./niri/cfg;
    xdg.configFile."kanshi/config".source = ./niri/kanshi-config;
  };
}
