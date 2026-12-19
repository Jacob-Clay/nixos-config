{ self, inputs, ... }: {
  flake.modules.nixos.framework = { ... }: {
    imports = [
      ./framework/_hardware-configuration.nix
      inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3
    ];
    networking.hostName = "framework";
    # from the installer's configuration.nix; never change it
    system.stateVersion = "26.11";
    my.flakePath = "/home/jacobc/nixos-config";
  };

  flake.nixosConfigurations.framework = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.modules.nixos; [
      base
      framework
      desktop
      niri
      noctalia
      umbriel
      limine
    ];
  };
}
