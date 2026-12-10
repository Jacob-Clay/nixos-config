{ self, inports, ... }: {
  flake.modules.nixos.base = {
    programs.kdeconnect.enable = true;
    programs.localsend.enable = true;
    home-manager.sharedModules = [ self.modules.homeManager.apps ];
  };

  flake.modules.homeManager.apps = { pkgs, ... }: {
    home.packages = with pkgs; [
      librewolf
      keepassxc
      spotify
      discord
      zapzap
      qbittorrent
      proton-vpn
    ];
  };
}
