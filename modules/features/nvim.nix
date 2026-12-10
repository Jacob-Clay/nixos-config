{ self, inputs, ... }: {
  flake.modules.nixos.base = {
    home-manager.sharedModules = [ self.modules.homeManager.nvim ];
  };

  flake.modules.homeManager.nvim = { pkgs, ... }: {
    imports = [ inputs.lazyvim.homeManagerModules.default ];

    programs.lazyvim = {
      enable = true;
      configFiles = ./nvim;
      
      extras = {
        coding.neogen.enable = true;
        coding.yanky.enable = true;
        dap.core.enable = true;
        editor.inc-rename.enable = true;
        lang.java.enable = true;
        lang.json.enable = true;
        lang.markdown.enable = true;
        lang.python.enable = true;
        lang.tex.enable = true;
        lang.toml.enable = true;
        lang.yaml.enable = true;
        test.core.enable = true;
        util.dot.enable = true;
        util.mini-hipatterns.enable = true;
      };

      extraPackages = with pkgs; [
        # LazyVim core: lua, shell
        lua-language-server stylua shfmt shellcheck
        # json / yaml / toml / markdown
        vscode-langservers-extracted yaml-language-server taplo
        marksman markdownlint-cli2 markdown-toc
        # python (uv for my coverage keymap)
        basedpyright ruff uv
        # java
        jdt-language-server jdk
        # tex + math rendering (latex2text, snacks images)
        texlab python3Packages.pylatexenc imagemagick ghostscript
        (texliveBasic.withPackages (ps: [ ps.collection-latexextra]))
      ];
    };
  };
}
