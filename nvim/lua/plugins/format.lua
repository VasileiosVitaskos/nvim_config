return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = function()
      return {
        formatters_by_ft = require("core.langs").formatters(),
        format_on_save = function()
          if vim.g.no_format_on_save then
            return
          end
          return { timeout_ms = 1500, lsp_format = "fallback" }
        end,
      }
    end,
  },

  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "BufNewFile" },
    config = function()
      local lint = require("lint")
      local wanted = require("core.langs").linters()
      local available = {}
      for ft, names in pairs(wanted) do
        local list = {}
        for _, name in ipairs(names) do
          local linter = lint.linters[name]
          local cmd = type(linter) == "table" and linter.cmd or name
          if type(cmd) == "function" or vim.fn.executable(cmd) == 1 then
            table.insert(list, name)
          end
        end
        available[ft] = list
      end
      lint.linters_by_ft = available
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
        group = vim.api.nvim_create_augroup("lint", { clear = true }),
        callback = function()
          lint.try_lint()
        end,
      })
      lint.try_lint()
    end,
  },
}
