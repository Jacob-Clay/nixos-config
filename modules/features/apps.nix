{ self, inputs, ... }: {
  flake.modules.nixos.base = { pkgs, ... }: {
    programs.kdeconnect.enable = true;
    programs.localsend.enable = true;
    # System-wide so polkitd sees KeePassXC's policy file (needed for Quick Unlock)
    environment.systemPackages = [ pkgs.keepassxc ];
    home-manager.sharedModules = [ self.modules.homeManager.apps ];
  };

  flake.modules.homeManager.apps = { config, pkgs, ... }: {
    home.packages = with pkgs; [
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
        "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme";
        "layout.css.prefers-color-scheme.content-override" = 0;
        "browser.startup.page" = 3;
        "identity.fxaccounts.enabled" = true;
        "widget.use-xdg-desktop-portal.file-picker" = 1;

        # No built-in password, card or address storage (KeePassXC handles credentials)
        "signon.rememberSignons" = false;
        "extensions.formautofill.creditCards.enabled" = false;
        "extensions.formautofill.addresses.enabled" = false;
        # Don't remember what's typed into forms and search boxes
        "browser.formfill.enable" = false;

        # SudokuPad needs to see Shift/Ctrl being held
        "privacy.fingerprintingProtection.granularOverrides" = builtins.toJSON [
          {
            firstPartyDomain = "sudokupad.app";
            overrides = "-WidgetEvents,-KeyboardEvents";
          }
        ];
      };
    };

    xdg.configFile."librewolf/librewolf/librewolf.overrides.cfg".source =
      config.home.file.".librewolf/librewolf.overrides.cfg".source;
  };
}
