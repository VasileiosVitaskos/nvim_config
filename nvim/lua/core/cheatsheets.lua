local M = {}

local function repo_root()
  local cfg = vim.uv.fs_realpath(vim.fn.stdpath("config")) or vim.fn.stdpath("config")
  return vim.fs.dirname(cfg)
end

function M.open(path)
  if vim.fn.filereadable(path) == 0 then
    vim.notify("Not found: " .. path, vim.log.levels.WARN)
    return
  end
  vim.cmd("vsplit " .. vim.fn.fnameescape(path))
  vim.bo.readonly = true
  vim.bo.modifiable = false
  vim.bo.buflisted = false
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = true, silent = true })
end

function M.doc(name)
  return function()
    M.open(repo_root() .. "/docs/" .. name)
  end
end

function M.language()
  local spec = require("core.langs").for_filetype(vim.bo.filetype)
  if not spec then
    vim.notify("No cheatsheet for filetype '" .. vim.bo.filetype .. "'. Try <leader>kc / kx / kp ...")
    return
  end
  M.open(spec.dir .. "/cheatsheet.md")
end

local function lang(name)
  return function()
    M.open(vim.fn.stdpath("config") .. "/lua/lang/" .. name .. "/cheatsheet.md")
  end
end

function M.setup()
  local map = vim.keymap.set
  map("n", "<leader>h", M.language, { desc = "Cheatsheet for this language" })
  map("n", "<leader>kk", M.doc("KEYS.md"), { desc = "Keys of this config" })
  map("n", "<leader>kn", M.doc("NVIM_GIT_LINUX.md"), { desc = "Neovim / Git / Linux" })
  map("n", "<leader>kh", M.doc("NETWORK.md"), { desc = "Network toolkit (90s)" })
  map("n", "<leader>ks", M.doc("SSH.md"), { desc = "SSH guide" })
  map("n", "<leader>kc", lang("c"), { desc = "C" })
  map("n", "<leader>kx", lang("cpp"), { desc = "C++" })
  map("n", "<leader>kp", lang("python"), { desc = "Python" })
  map("n", "<leader>kl", lang("lua"), { desc = "Lua" })
  map("n", "<leader>ko", lang("ocaml"), { desc = "OCaml" })
  map("n", "<leader>kH", lang("haskell"), { desc = "Haskell" })
  map("n", "<leader>kb", lang("bash"), { desc = "Bash" })
end

return M
