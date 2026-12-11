{ self, inputs, ... }: {
  flake.modules.nixos.umbriel = { ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];
    programs.umbriel.enable = true;
    home-manager.sharedModules = [ self.modules.homeManager.umbriel ];
  };

  flake.modules.homeManager.umbriel = { ... }: {
    xdg.configFile."umbriel/config.toml".source = ./umbriel/config.toml;
  };
}
