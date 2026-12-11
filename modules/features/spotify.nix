{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    home-manager.sharedModules = [ self.modules.homeManager.spotify ];
  };

  flake.modules.homeManager.spotify =
    { pkgs, ... }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];
      programs.spicetify = {
        enable = true;
        theme = spicePkgs.themes.catppuccin;
        colorScheme = "mocha";
      };
    };
}
