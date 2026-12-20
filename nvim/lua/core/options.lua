vim.g.have_nerd_font = vim.env.NVIM_NERD_FONT ~= "0"

local o = vim.opt

o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.colorcolumn = "80"
o.scrolloff = 8
o.sidescrolloff = 8
o.wrap = false

o.tabstop = 4
o.shiftwidth = 4
o.softtabstop = 4
o.expandtab = true
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

o.splitright = true
o.splitbelow = true
o.mouse = "a"
o.clipboard = "unnamedplus"
o.undofile = true
o.swapfile = false
o.confirm = true
o.updatetime = 250
o.timeoutlen = 400

o.termguicolors = true
o.showmode = false
o.laststatus = 3
o.pumheight = 12
o.winborder = "single"
o.guicursor = "n-v-c-sm:block,i-ci-ve:block-blinkwait300-blinkon400-blinkoff250,r-cr-o:hor20"
o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
o.fillchars = {
  eob = " ",
  vert = "║",
  horiz = "═",
  horizup = "╩",
  horizdown = "╦",
  vertleft = "╣",
  vertright = "╠",
  verthoriz = "╬",
  fold = " ",
}

o.foldlevel = 99
o.foldlevelstart = 99
