local M = {}

local pending = {}

local function executable(name)
  local cfg = vim.lsp.config[name]
  local cmd = cfg and cfg.cmd
  if type(cmd) == "function" then
    return true
  end
  return type(cmd) == "table" and vim.fn.executable(cmd[1]) == 1
end

local function enable_ready()
  local still = {}
  for _, name in ipairs(pending) do
    if executable(name) then
      vim.lsp.enable(name)
    else
      table.insert(still, name)
    end
  end
  pending = still
end

local function on_attach(ev)
  local buf = ev.buf
  local client = vim.lsp.get_client_by_id(ev.data.client_id)
  local function map(lhs, rhs, desc, mode)
    vim.keymap.set(mode or "n", lhs, rhs, { buffer = buf, desc = desc })
  end
  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("gD", vim.lsp.buf.declaration, "Go to declaration")
  map("gy", vim.lsp.buf.type_definition, "Go to type definition")
  map("<leader>lf", function()
    require("conform").format({ bufnr = buf, lsp_format = "fallback" })
  end, "Format file")
  map("<leader>ld", vim.diagnostic.open_float, "Diagnostic under cursor")
  map("<leader>la", vim.lsp.buf.code_action, "Code action", { "n", "v" })
  map("<leader>ln", vim.lsp.buf.rename, "Rename symbol")
  map("<leader>lh", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
  end, "Toggle inlay hints")
  map("<leader>li", "<cmd>checkhealth vim.lsp<CR>", "LSP info")
  if client and client.name == "clangd" then
    map("<leader>lo", "<cmd>LspClangdSwitchSourceHeader<CR>", "Switch .c/.h")
  end
end

function M.setup()
  local ok, blink = pcall(require, "blink.cmp")
  local capabilities = ok and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()
  vim.lsp.config("*", { capabilities = capabilities })

  for name, cfg in pairs(require("core.langs").servers()) do
    vim.lsp.config(name, cfg)
    table.insert(pending, name)
  end
  table.sort(pending)
  enable_ready()

  vim.api.nvim_create_autocmd("User", {
    pattern = "MasonToolsUpdateCompleted",
    callback = function()
      vim.schedule(enable_ready)
    end,
  })
  vim.api.nvim_create_autocmd("LspAttach", { callback = on_attach })

  vim.diagnostic.config({
    virtual_text = { current_line = true, prefix = "■", spacing = 2 },
    severity_sort = true,
    underline = { severity = { min = vim.diagnostic.severity.WARN } },
    update_in_insert = false,
    float = { border = "single", source = true },
    signs = {
      text = {
        [vim.diagnostic.severity.ERROR] = "E",
        [vim.diagnostic.severity.WARN] = "W",
        [vim.diagnostic.severity.INFO] = "I",
        [vim.diagnostic.severity.HINT] = "H",
      },
    },
  })
end

M.pending = function()
  return pending
end

return M
