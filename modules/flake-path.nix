{ self, inputs, ... }: {
  flake.modules.nixos.base = { lib, ... }: {
    options.my.flakePath = lib.mkOption {
      type = lib.types.str;
      description = "Absolute path of the nixos-config checkout on this machine.";
      example = "/home/jacobc/nixos-config/";
    };
  };
}
