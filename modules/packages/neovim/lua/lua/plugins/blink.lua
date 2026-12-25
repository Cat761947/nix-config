require("blink.cmp").setup({
  signature = { enabled = true },

  fuzzy = { implementation = "rust" },

  completion = { ghost_text = { enabled = true } },

  keymap = {
    preset = "none",

    ["<C-j>"] = { "select_next", "fallback" },
    ["<C-k>"] = { "select_prev", "fallback" },

    ["<C-l>"] = { "scroll_documentation_down", "scroll_signature_down", "fallback" },
    ["<C-h>"] = { "scroll_documentation_up", "scroll_signature_up", "fallback" },

    ["<C-space>"] = { "show", "select_and_accept", "fallback" },

    ["<C-c>"] = { "cancel", "fallback" },

    ["<C-f>"] = { "show", "show_documentation", "hide_documentation", "fallback" },
    ["<C-s>"] = { "show_signature", "hide_signature", "fallback" },
  },

  cmdline = {
    keymap = { preset = "inherit" },
    completion = { menu = { auto_show = true } },
  },
})
