local group = vim.api.nvim_create_augroup("core", { clear = true })
local au = vim.api.nvim_create_autocmd

au("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

au("BufReadPost", {
  group = group,
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    local lines = vim.api.nvim_buf_line_count(ev.buf)
    if mark[1] > 0 and mark[1] <= lines and vim.bo[ev.buf].filetype ~= "gitcommit" then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

au("VimResized", {
  group = group,
  command = "wincmd =",
})

au("TermOpen", {
  group = group,
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
    vim.opt_local.colorcolumn = ""
  end,
})

au("FileType", {
  group = group,
  pattern = { "help", "qf", "man", "checkhealth", "lspinfo" },
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = ev.buf, silent = true })
  end,
})

au("FileType", {
  group = group,
  pattern = "markdown",
  callback = function(ev)
    vim.diagnostic.enable(false, { bufnr = ev.buf })
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

au("FileType", {
  group = group,
  pattern = { "c", "cpp", "lua", "ocaml", "haskell", "sh", "bash" },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
  end,
})

au("FileType", {
  group = group,
  pattern = { "make" },
  callback = function()
    vim.opt_local.expandtab = false
  end,
})
