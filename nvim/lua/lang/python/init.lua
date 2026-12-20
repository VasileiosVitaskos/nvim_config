local function python_for(path)
  local venv = vim.fs.find(".venv", { upward = true, path = vim.fs.dirname(path), type = "directory" })[1]
  if venv and vim.fn.executable(venv .. "/bin/python") == 1 then
    return vim.fn.shellescape(venv .. "/bin/python")
  end
  return "python3"
end

return {
  filetypes = { "python" },
  parsers = { "python" },
  mason = { "basedpyright", "ruff" },
  servers = {
    basedpyright = {
      settings = {
        basedpyright = {
          analysis = {
            typeCheckingMode = "off",
            diagnosticMode = "openFilesOnly",
            autoImportCompletions = true,
          },
        },
      },
    },
    ruff = {
      on_attach = function(client)
        client.server_capabilities.hoverProvider = false
      end,
    },
  },
  formatters = { python = { "ruff_organize_imports", "ruff_format" } },
  run = function(file, _, path)
    local py = python_for(path)
    return {
      build = py .. " -m py_compile " .. file .. " && echo syntax OK",
      run = py .. " -u " .. file,
    }
  end,
}
