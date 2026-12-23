{self, ...}: {
  flake.modules.darwin.feature-terminal-main = {
    pkgs,
    config,
    ...
  }: let
    selfpkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs = {
      zsh.enable = true;
      bash.enable = true;
      fish.enable = true;
      fish.package = selfpkgs.shell-fish-main;
    };

    environment.systemPackages = [selfpkgs.terminal-ghostty-main];

    home-manager.users.${config.system.primaryUser}.imports = [self.homeModules.feature-ghostty-config];
  };
}
