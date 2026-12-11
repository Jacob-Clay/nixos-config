{ self, inputs, ... }: {
  flake.modules.nixos.desktop = { ... }: {
    home-manager.sharedModules = [ self.modules.homeManager.desktop ];
  };

  flake.modules.homeManager.desktop = { pkgs, ... }: {
    home.packages = with pkgs; [
      wl-clipboard
      kanshi
    ];
    home.pointerCursor = {
      enable = true;
      name = "capitaine-cursors";
      package = pkgs.capitaine-cursors;
      size = 24;
      gtk.enable = true;
    };
    gtk.enable = true;

    xdg.configFile = {
      "kanshi/config".source = ./desktop/kanshi-config;
    };
  };
}
