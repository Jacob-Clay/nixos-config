{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    networking.firewall = {
      allowedTCPPorts = [ 22000 ];
      allowedUDPPorts = [
        22000
        21027
      ];
    };
    home-manager.sharedModules = [ self.modules.homeManager.syncthing ];
  };

  flake.modules.homeManager.syncthing = { ... }: {
    services.syncthing.enable = true;
  };
}
