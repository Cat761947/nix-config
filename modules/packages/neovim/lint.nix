{lib, ...}: {
  flake.wrappers.wrapper-neovim-lint = {pkgs, ...}: let
    linters = with pkgs; {
      markdown = {
        pkg = markdownlint-cli2;
        data = ["markdownlint-cli2"];
      };
      rust = {
        pkg = null;
        data = ["clippy"];
      };
    };
  in {
    settings.linters = builtins.mapAttrs (_: value: value.data) linters;

    specs.lint = {
      data = pkgs.vimPlugins.nvim-lint;
      config = "require('lua.lint')";
    };

    runtimePkgs =
      lib.mapAttrsToList (_: data: data.pkg)
      (lib.filterAttrs (_: value: value.pkg != null) linters);
  };
  perSystem.wrappers.packages.wrapper-neovim-lint = true;
}
