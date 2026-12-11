{ self, inputs, ... }: {
  flake.modules.nixos.umbriel = { ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];
    programs.umbriel.enable = true;
    home-manager.sharedModules = [ self.modules.homeManager.umbriel ];
  };

  flake.modules.homeManager.umbriel = { ... }: {
    imports = [ inputs.umbriel.homeModules.default ];
    programs.umbriel = {
      enable = true;
      package = null; # the NixOS module already installs it
      settings = import ./umbriel/_settings.nix;
    };
  };
}
