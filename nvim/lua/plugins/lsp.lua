return {
  {
    "mason-org/mason.nvim",
    lazy = false,
    priority = 900,
    opts = { ui = { border = "single" } },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    lazy = false,
    dependencies = { "mason-org/mason.nvim" },
    opts = function()
      return {
        ensure_installed = require("core.langs").mason(),
        run_on_start = true,
        start_delay = 1000,
        auto_update = false,
      }
    end,
  },

  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
    config = function()
      require("core.lsp").setup()
    end,
  },
}
