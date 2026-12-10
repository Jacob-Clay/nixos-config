{ self, inputs, ... }: {
  flake.modules.nixos.noctalia = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.noctalia ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ "jacobc" ];
    };

    home-manager.sharedModules = [ self.modules.homeManager.noctalia ];
    security.pam.services.greetd.enableGnomeKeyring = true;
  };

  flake.modules.homeManager.noctalia = {
    xdg.configFile."noctalia/noctalia-config.toml".source = ./noctalia/noctalia-config.toml;
  };
}
