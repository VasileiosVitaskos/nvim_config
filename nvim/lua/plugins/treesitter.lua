return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup({})
      local missing = {}
      local installed = ts.get_installed()
      for _, p in ipairs(require("core.langs").parsers()) do
        if not vim.tbl_contains(installed, p) then
          table.insert(missing, p)
        end
      end
      if #missing > 0 and vim.fn.executable("tree-sitter") == 1 then
        ts.install(missing)
      elseif #missing > 0 then
        vim.schedule(function()
          vim.notify("tree-sitter CLI not found: run install.sh to get parsers", vim.log.levels.WARN)
        end)
      end
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
        callback = function(ev)
          if pcall(vim.treesitter.start, ev.buf) then
            vim.wo[0][0].foldmethod = "expr"
            vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          end
        end,
      })
    end,
  },
}
