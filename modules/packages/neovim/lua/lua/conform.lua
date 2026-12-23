require("conform").setup({
  formatters_by_ft = require("nix-info").settings.formatters,
  default_format_opts = {
    stop_after_first = true,
  },
  format_on_save = {
    timeout_ms = 500,
  },
})
