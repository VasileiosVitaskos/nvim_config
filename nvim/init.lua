vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.wsl")
require("core.lazy")
require("core.keymaps")
require("core.autocmds")
require("core.runner").setup()
require("core.cheatsheets").setup()
