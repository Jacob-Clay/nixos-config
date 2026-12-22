{ self, inputs, ... }: {
  flake.modules.nixos.base = { pkgs, ... }: {
    programs.zsh = {
      enable = true;
      enableGlobalCompInit = false;
    };
    users.defaultUserShell = pkgs.zsh;
    environment.pathsToLink = [ "/share/zsh" ];
    home-manager.sharedModules = [ self.modules.homeManager.zsh ];
  };

  flake.modules.homeManager.zsh = { lib, pkgs, ... }: {
    home = {
      packages = with pkgs; [
        eza
        bat
        bat-extras.batman
        aria2
      ];
      sessionPath = [ "$HOME/.local/bin" ];
      sessionVariables = {
        EDITOR = "nvim";
        BAT_THEME = "Catppuccin Mocha";
      };
    };

    programs = {
      fzf.enable = true;
      zoxide.enable = true;

      tealdeer = {
        enable = true;
        settings.updates.auto_update = true;
      };

      aria2 = {
        enable = true;
        settings = {
          max-connection-per-server = 8;
          split = 8;
          min-split-size = "5M";
        };
      };

      zsh = {
        enable = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        historySubstringSearch.enable = true;

        oh-my-zsh = {
          enable = true;
          plugins = [
            "git"
            "sudo"
            "extract"
            "copyfile"
          ];
          extraConfig = ''
            DISABLE_MAGIC_FUNCTIONS="true"
            ENABLE_CORRECTION="true"
            COMPLETION_WAITING_DOTS="true"
          '';
        };

        plugins = [
          {
            name = "powerlevel10k";
            src = pkgs.zsh-powerlevel10k;
            file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
          }
          {
            name = "you-should-use";
            src = pkgs.zsh-you-should-use;
            file = "share/zsh/plugins/you-should-use/you-should-use.plugin.zsh";
          }
        ];

        history = {
          ignorePatterns = [
            "\\&"
            "[bf]g"
            "c"
            "clear"
            "history"
            "exit"
            "q"
            "pwd"
            "* --help"
          ];
          ignoreAllDups = true;
          share = false;
        };
        setOptions = [ "INC_APPEND_HISTORY" ];

        shellAliases = {
          h = "history";
          hg = "history | grep ";
          cat = "bat";
          man = "batman";
          make = "make -j$(nproc)";
          ninja = "ninja -j$(nproc)";
          n = "ninja";
          c = "clear";
          jctl = "journalctl -p 3 -xb";
          ga = "git add .";
          gc = "git commit -m";
          ls = "eza --icons always";
          ll = "eza -lh --icons --git";
          la = "eza -lah --icons --git";
          tree = "eza --tree --icons";
          rebuild = "nh os switch";
          update = "nh os switch --update";
        };

        initContent = lib.mkMerge [
          (lib.mkBefore ''
            if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
              source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
              fi
          '')
          (lib.mkAfter "source ${./zsh/p10k.zsh}")
        ];
      };
    };
  };
}
