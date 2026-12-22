{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    programs.steam.enable = true;
    home-manager.sharedModules = [ self.modules.homeManager.lutris ];
  };

  flake.modules.homeManager.lutris = { pkgs, ... }: {
    programs.lutris = {
      enable = true;
      protonPackages = [ pkgs.proton-ge-bin ];
      defaultWinePackage = pkgs.proton-ge-bin;
    };
  };
}
