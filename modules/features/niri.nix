{ self, inputs, ... }: {
  flake.modules.nixos.niri = { pkgs, ... }: {
    programs.niri.enable = true;
    environment.systemPackages = [ pkgs.xwayland-satellite ];
    home-manager.sharedModules = [ self.modules.homeManager.niri ];
  };

  flake.modules.homeManager.niri = { pkgs, ... }: {
    home.packages = with pkgs; [
      kanshi
      wl-clipboard
      nautilus
      capitaine-cursors
    ];
    xdg.configFile = {

      "niri/config.kdl".source = ./niri/config.kdl;
      "niri/cfg".source = ./niri/cfg;
      "kanshi/config".source = ./niri/kanshi-config;
    };
  };
}
