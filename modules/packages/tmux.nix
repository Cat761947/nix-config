{self, ...}: {
  flake.wrappers.tmux = {
    wlib,
    config,
    pkgs,
    ...
  }: let
    # nixpkgs catppuccin plugin is outdated
    catppuccinPlugin = pkgs.fetchFromGitHub {
      owner = "catppuccin";
      repo = "tmux";
      rev = "v2.3.2";
      hash = "sha256-BIuMmx+UQR3pX692yRYQprpnSYxnusmydHUOVSnbTIU=";
    };
  in {
    imports = with self.wrapperModules; [
      wlib.wrapperModules.tmux
      config-catppuccin-flavour
      config-xdg-directories
    ];

    plugins = with pkgs.tmuxPlugins; [
      {
        name = "catppuccin";
        plugin = catppuccinPlugin;
        before = ["cpu" "battery"];
        configBefore = ''
          set -g @catppuccin_flavor "${config.catppuccinFlavour}"
          set -g @catppuccin_window_status_style "rounded"
        '';
        configAfter = ''
          set -g status-right-length 100
          set -g status-left-length 100
          set -g status-left ""
          set -g status-right "#{E:@catppuccin_status_application}"
          set -agF status-right "#{E:@catppuccin_status_cpu}"
          set -agF status-right "#{E:@catppuccin_status_ram}"
          set -ag status-right "#{E:@catppuccin_status_session}"
          set -ag status-right "#{E:@catppuccin_status_uptime}"
          set -agF status-right "#{E:@catppuccin_status_battery}"
        '';
      }
      {
        name = "battery";
        plugin = battery;
      }
      {
        name = "cpu";
        plugin = cpu;
      }
      {
        name = "vim-tmux-navigator";
        plugin = vim-tmux-navigator;
      }
    ];

    allowPassthrough = false;
    clock24 = false;
    mouse = false;
    disableConfirmationPrompt = false;
    modeKeys = "vi";
    statusKeys = "vi";
    prefix = "C-q";
    secureSocket = true;

    configBefore = ''
      set-option -g status-position top

      bind-key h select-pane -L
      bind-key j select-pane -D
      bind-key k select-pane -U
      bind-key l select-pane -R
    '';

    runShell =
      if (config.xdgDirectories.XDG_RUNTIME_DIR != null)
      then ["mkdir -p ${config.xdgDirectories.XDG_RUNTIME_DIR}"]
      else [];
  };
}
