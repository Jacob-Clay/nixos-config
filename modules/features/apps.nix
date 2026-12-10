{ self, inports, ... }: {
  flake.modules.nixos.base = {
    programs.kdeconnect.enable = true;
    programs.localsend.enable = true;
    home-manager.sharedModules = [ self.modules.homeManager.apps ];
  };

  flake.modules.homeManager.apps = { pkgs, ... }: {
    home.packages = with pkgs; [
      keepassxc
      spotify
      discord
      zapzap
      qbittorrent
      proton-vpn
    ];
    programs.librewolf = {
      enable = true;
      settings = {
        "privacy.sanitize.sanitizeOnShutdown" = true;
        "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
        "privacy.clearOnShutdown_v2.cache" = true;
        "privacy.resistFingerprinting" = false;
        "privacy.fingerprintingProtection" = true;
        "privacy.fingerprintingProtection.overrides" = "+AllTargets, -CSSPreferColorScheme";
        "layout.css.prefers-color-scheme.content-override" = 0;
        "browser.startup.page" = 3;
        "identity.fxaccounts.enabled" = true;
      };
    };
  };
}
