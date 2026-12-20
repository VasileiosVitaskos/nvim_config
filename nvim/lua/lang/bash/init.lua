return {
  filetypes = { "sh", "bash" },
  parsers = { "bash" },
  mason = { "bash-language-server", "shellcheck", "shfmt" },
  servers = { bashls = {} },
  formatters = { sh = { "shfmt" }, bash = { "shfmt" } },
  run = function(file)
    return {
      build = "bash -n " .. file .. " && shellcheck " .. file .. " && echo syntax OK",
      run = "bash " .. file,
    }
  end,
}
