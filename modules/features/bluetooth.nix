{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    hardware.bluetooth.enable = true;
  };
}
