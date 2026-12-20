return {
  filetypes = { "haskell" },
  parsers = { "haskell" },
  servers = { hls = {} },
  formatters = { haskell = { "ormolu" } },
  run = function(file, exe)
    local objdir = vim.fn.shellescape(vim.fn.stdpath("cache") .. "/run/hs")
    return {
      build = "ghc -O0 -outputdir " .. objdir .. " " .. file .. " -o " .. exe,
      run = "runghc " .. file,
    }
  end,
}
