{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    programs.steam.enable = true;
  };
}
