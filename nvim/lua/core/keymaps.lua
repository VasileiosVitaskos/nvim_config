local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save" })
map("n", "<leader>W", "<cmd>wall<CR>", { desc = "Save all" })
map("n", "<leader>Q", "<cmd>qall<CR>", { desc = "Quit all" })

map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Taller window" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Shorter window" })
map("n", "<C-Left>", "<cmd>vertical resize -4<CR>", { desc = "Narrower window" })
map("n", "<C-Right>", "<cmd>vertical resize +4<CR>", { desc = "Wider window" })
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<CR>", { desc = "Split horizontal" })
map("n", "<leader>sc", "<C-w>c", { desc = "Close window" })
map("n", "<leader>so", "<C-w>o", { desc = "Only this window" })

map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal mode" })
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Window left" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Window right" })

map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
map("n", "n", "nzzzv", { desc = "Next match (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous match (centered)" })
map("n", "J", "mzJ`z", { desc = "Join lines, keep cursor" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("v", "<", "<gv", { desc = "Indent left, keep selection" })
map("v", ">", ">gv", { desc = "Indent right, keep selection" })
map("x", "<leader>p", '"_dP', { desc = "Paste over, keep register" })

map("n", "<leader>co", "<cmd>copen<CR>", { desc = "Quickfix list" })
map("n", "]q", "<cmd>cnext<CR>zz", { desc = "Next quickfix" })
map("n", "[q", "<cmd>cprev<CR>zz", { desc = "Previous quickfix" })

map("n", "<leader>uw", "<cmd>set wrap!<CR>", { desc = "Toggle wrap" })
map("n", "<leader>un", "<cmd>set relativenumber!<CR>", { desc = "Toggle relative numbers" })
map("n", "<leader>us", "<cmd>set spell!<CR>", { desc = "Toggle spell" })
map("n", "<leader>ut", function()
  require("core.theme").cycle()
end, { desc = "Cycle theme" })
map("n", "<leader>ud", function()
  local vt = vim.diagnostic.config().virtual_text
  local all = type(vt) == "table" and vt.current_line
  vim.diagnostic.config({ virtual_text = { current_line = not all, prefix = "■", spacing = 2 } })
  vim.notify("inline diagnostics: " .. (all and "every line" or "cursor line only"))
end, { desc = "Diagnostics: cursor line / every line" })
map("n", "<leader>uf", function()
  vim.g.no_format_on_save = not vim.g.no_format_on_save
  vim.notify("format on save: " .. (vim.g.no_format_on_save and "OFF" or "ON"))
end, { desc = "Toggle format on save" })
