{self, ...}: {
  flake.modules.darwin.feature-terminal-main = {pkgs, ...}: let
    selfpkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs = {
      zsh.enable = true;
      bash.enable = true;
      fish.enable = true;
      fish.package = selfpkgs.shell-fish-main;
    };

    environment.systemPackages = [selfpkgs.terminal-ghostty-main];
  };
}
