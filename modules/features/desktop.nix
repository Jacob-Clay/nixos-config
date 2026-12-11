{ self, inputs, ... }: {
  flake.modules.nixos.desktop = { ... }: {
    home-manager.sharedModules = [ self.modules.homeManager.desktop ];
  };

  flake.modules.homeManager.desktop = { pkgs, ... }: {
    home.packages = [ pkgs.wl-clipboard ];
    home.pointerCursor = {
      name = "capitaine-cursors";
      package = pkgs.capitaine-cursors;
      size = 24;
      gtk.enable = true;
    };
    gtk.enable = true;
  };
}
