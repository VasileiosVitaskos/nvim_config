return {
  filetypes = { "lua" },
  parsers = { "lua", "luadoc" },
  mason = { "lua-language-server", "stylua" },
  servers = {
    lua_ls = {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          diagnostics = { globals = { "vim" } },
          workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
          telemetry = { enable = false },
        },
      },
    },
  },
  formatters = { lua = { "stylua" } },
  run = function(file)
    local check = vim.fn.shellescape(vim.fn.stdpath("config") .. "/lua/lang/lua/check.lua")
    return {
      build = "nvim -l " .. check .. " " .. file,
      run = "nvim -l " .. file,
    }
  end,
}
