{
  flake.modules.nixos.base = {
    users.users.jacobc = {
      isNormalUser = true;
      description = "Jacob Clay";
      extraGroups = ["networkmanager" "wheel" ];
    };
  };
}
