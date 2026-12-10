{ self, inputs, ... }: {
  flake.modules.nixos.base = {
    programs.nh = {
      enable = true;
      flake = "/home/jacobc/nixos-config";
      clean = {
        enable = true;
        extraArgs = "--keep 5 --keep-since 14d";
      };
    };
  };
}
