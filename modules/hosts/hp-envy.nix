{ self, inputs, ... }: {
  flake.modules.nixos.hp-envy = { ... }: {
    imports = [ ./hp-envy/_hardware-configuration.nix ];
    networking.hostName = "hp-envy";
    system.stateVersion = "26.11";
    boot.loader.systemd-boot.extraEntries."cachyos.conf" = ''
      title CachyOS
      efi /EFI/limine/BOOTX64.EFI
    '';
    my.flakePath = "/home/jacobc/nixos-config";
  };

  flake.nixosConfigurations.hp-envy = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.modules.nixos; [
      base
      hp-envy
      desktop
      niri
      noctalia
      umbriel
    ];
  };
}
