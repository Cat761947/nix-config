{lib, ...}: {
  flake.wrappers.wrapper-neovim-conform = {pkgs, ...}: let
    formatters = with pkgs; {
      nix = {
        pkg = alejandra;
        data = ["nixfmt" "alejandra"];
      };
      lua = {
        pkg = stylua;
        data = ["stylua"];
      };
      markdown = {
        pkg = prettier;
        data = ["prettier"];
      };
      rust = {
        pkg = null;
        data = ["rustfmt"];
      };
    };
  in {
    settings.formatters = builtins.mapAttrs (_: value: value.data) formatters;

    specs.conform = {
      data = pkgs.vimPlugins.conform-nvim;
      config = "require('lua.conform')";
    };

    runtimePkgs =
      lib.mapAttrsToList (_: data: data.pkg)
      (lib.filterAttrs (_: value: value.pkg != null) formatters);
  };
  perSystem.wrappers.packages.wrapper-neovim-conform = true;
}
