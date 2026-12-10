{ self, inputs, ... }: {
  flake.modules.nixos.niri = { lib, pkgs, ... }: {
    services.gvfs.enable = true;
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
    home-manager.sharedModules = [ self.modules.homeManager.luciole ];

    programs.niri.useNautilus = false;
    xdg.portal = {
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs.xdg-desktop-portal-gtk
      ];
      config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce [
        "luciole"
        "gtk"
      ];
    };
  };

  flake.modules.homeManager.luciole = { ... }: {
    imports = [ inputs.luciole.homeModules.default ];
    programs.luciole.enable = true;
    xdg.mimeApps = {
      enable = true;
      defaultApplications."inode/directory" = "dev.noctalia.luciole.desktop";
    };
  };
}
