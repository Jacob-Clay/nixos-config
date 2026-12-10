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
      inputs.niri-adv-rules.packages.${pkgs.stdenv.hostPlatform.system}.default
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

      "niri/config.kdl".source = ./niri/config.kdl;
      "niri/cfg".source = ./niri/cfg;
      "kanshi/config".source = ./niri/kanshi-config;
      "niri-adv-rules/config.json".source = ./niri/adv-rules.json;
    };
  };
}
