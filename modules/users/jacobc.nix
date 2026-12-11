{ self, inputs, ... }: {
  flake.modules.nixos.base = { ... }: {
    users.users.jacobc = {
      isNormalUser = true;
      description = "Jacob Clay";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
    home-manager.users.jacobc = {
      home.stateVersion = "26.11";
      programs.git.settings.user = {
        name = "Jacob Clay";
        email = "144269607+Jacob-Clay@users.noreply.github.com";
      };
    };
  };
}
