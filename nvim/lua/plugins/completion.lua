local off_filetypes = { "markdown", "text", "gitcommit", "TelescopePrompt" }

return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    opts = {
      enabled = function()
        return not vim.tbl_contains(off_filetypes, vim.bo.filetype) and vim.bo.buftype ~= "prompt"
      end,
      keymap = {
        preset = "default",
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        list = { selection = { preselect = false, auto_insert = false } },
        menu = {
          border = "single",
          draw = { columns = { { "label", "label_description", gap = 1 }, { "kind" } } },
        },
        documentation = { auto_show = true, auto_show_delay_ms = 400, window = { border = "single" } },
      },
      signature = { enabled = true, window = { border = "single" } },
      sources = {
        default = { "lsp", "path", "snippets" },
        providers = {
          lsp = { fallbacks = { "buffer" } },
          snippets = {
            min_keyword_length = 2,
            opts = { friendly_snippets = false, search_paths = { vim.fn.stdpath("config") } },
          },
          buffer = { min_keyword_length = 4, max_items = 5 },
        },
      },
      cmdline = { enabled = true, completion = { menu = { auto_show = false } } },
      fuzzy = { implementation = "prefer_rust_with_warning", max_typos = function() return 0 end },
    },
  },
}
