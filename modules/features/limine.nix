{ self, inputs, ... }: {
  flake.modules.nixos.limine = { lib, pkgs, ... }: {
    boot.loader.systemd-boot.enable = lib.mkForce false;
    boot.loader.limine = {
      enable = true;
      maxGenerations = 15;
     #  secureBoot.enable = true;
    };
    environment.systemPackages = [ pkgs.sbctl ];
  };
}
