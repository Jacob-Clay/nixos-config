{
  flake.modules.nixos.noctalia = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.noctalia ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ "jacobc" ];
    };
  };
}
