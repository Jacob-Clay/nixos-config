{ inputs, config, ... }: {
  flake.modules.nixos.hp-envy = {
    imports = [ ./hp-envy/_hardware-configuration.nix ];
    networking.hostName = "hp-envy";
    system.stateVersion = "26.11";
  };

  flake.nixosConfigurations.hp-envy = inputs.nixpkgs.lib.nixosSystem {
    modules = with config.flake.modules.nixos; [ base hp-envy ];
  };
}
