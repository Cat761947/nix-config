{
  flake.wrappers.wrapper-neovim-treesitter = {pkgs, ...}: let
    treesitter-grammars = [
      "nix"
      "rust"

      # Required for render-markdown.nvim
      "markdown"
      "markdown-inline"
      "html"
      "latex"
      "yaml"
    ];
  in {
    settings.treesitter_grammars = treesitter-grammars;

    specs.treesitter = {
      data = pkgs.vimPlugins.nvim-treesitter.withPlugins (
        plugins: (
          map (grammar: plugins.${grammar}) treesitter-grammars
        )
      );
      config = "require('lua.treesitter')";
    };

    runtimePkgs = [
      {
        data = pkgs.tree-sitter;
        prefix = true;
      }
    ];
  };
  perSystem.wrappers.packages.wrapper-neovim-treesitter = true;
}
