{ self, inputs, ... }: {
  flake.modules.nixos.base = { config, ... }: {
    programs.nh = {
      enable = true;
      flake = config.my.flakePath;
      clean = {
        enable = true;
        extraArgs = "--keep 5 --keep-since 14d";
      };
    };
  };
}
