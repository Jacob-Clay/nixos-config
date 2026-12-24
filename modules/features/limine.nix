{ self, inputs, ... }: {
  flake.modules.nixos.limine = { lib, pkgs, ... }: {
    boot.loader.systemd-boot.enable = lib.mkForce false;
    boot.loader.limine = {
      enable = true;
      maxGenerations = 15;
      secureBoot.enable = true;

      style = {
        wallpapers = [ ];
        interface = {
          brandingColor = "cba6f7";
          helpColor = "cba6f7";
          helpColorBright = "cba6f7";
        };
        graphicalTerminal = {
          palette = "1e1e2e;f38ba8;a6e3a1;f9e2af;89b4fa;f5c2e7;94e2d5;cdd6f4";
          brightPalette = "585b70;f38ba8;a6e3a1;f9e2af;89b4fa;f5c2e7;94e2d5;cdd6f4";
          foreground = "cdd6f4";
          background = "1e1e2e";
          brightForeground = "cdd6f4";
          brightBackground = "585b70";
        };
      };
    };
    environment.systemPackages = [ pkgs.sbctl ];
  };
}
