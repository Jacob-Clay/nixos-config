{ self, inputs, ... }: {
  flake.modules.nixos.noctalia = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.noctalia ];

    services = {
      displayManager.noctalia-greeter = {
        enable = true;
        passwordlessSyncUsers = [ "jacobc" ];
      };
      upower.enable = true;
      power-profiles-daemon.enable = true;
    };

    home-manager.sharedModules = [ self.modules.homeManager.noctalia ];
    security.pam.services.greetd.enableGnomeKeyring = true;

    qt = {
      enable = true;
      platformTheme = "qt5ct";
    };
    programs.dconf.enable = true;
  };

  flake.modules.homeManager.noctalia = { pkgs, ... }: {
    home.packages = [
      pkgs.adw-gtk3
      pkgs.dconf
    ];
    xdg.configFile."noctalia/noctalia-config.toml".source =
      pkgs.replaceVars ./noctalia/noctalia-config.toml
        {
          wallpaper = "${pkgs.noctalia}/share/noctalia/assets/noctalia-wallpaper.png";
        };
  };
}
