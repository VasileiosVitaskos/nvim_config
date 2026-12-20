local theme = require("core.theme")

local art = {
  "███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
  "████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
  "██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
  "██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
  "██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
  "╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
}

local function framed(lines, subtitle)
  local width = 0
  for _, l in ipairs(lines) do
    width = math.max(width, vim.fn.strdisplaywidth(l))
  end
  width = math.max(width, vim.fn.strdisplaywidth(subtitle)) + 4
  local function pad(s)
    local left = math.floor((width - vim.fn.strdisplaywidth(s)) / 2)
    local right = width - vim.fn.strdisplaywidth(s) - left
    return "║" .. string.rep(" ", left) .. s .. string.rep(" ", right) .. "║"
  end
  local out = { "╔" .. string.rep("═", width) .. "╗", pad("") }
  for _, l in ipairs(lines) do
    table.insert(out, pad(l))
  end
  table.insert(out, pad(""))
  table.insert(out, "╠" .. string.rep("═", width) .. "╣")
  table.insert(out, pad(subtitle))
  table.insert(out, "╚" .. string.rep("═", width) .. "╝")
  return out
end

local function machine()
  local host = vim.uv.os_gethostname()
  if vim.fn.has("wsl") == 1 then
    return host .. " (WSL)"
  end
  return host
end

return {
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("gruvbox").setup({ contrast = "hard", palette_overrides = { dark0 = "#000000" } })
      vim.cmd.colorscheme(theme.saved())
    end,
  },

  { "nvim-tree/nvim-web-devicons", lazy = true, enabled = vim.g.have_nerd_font },

  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    config = function()
      local dashboard = require("alpha.themes.dashboard")
      local v = vim.version()
      local version = string.format("v%d.%d.%d", v.major, v.minor, v.patch)
      dashboard.section.header.val = framed(art, "VITASKO SYSTEMS  ·  NEOVIM " .. version .. "  ·  " .. machine())
      dashboard.section.header.opts.hl = "AlphaHeader"
      local b = dashboard.button
      dashboard.section.buttons.val = {
        b("f", "[F]  Find file", "<cmd>Telescope find_files<CR>"),
        b("r", "[R]  Recent files", "<cmd>Telescope oldfiles<CR>"),
        b("g", "[G]  Grep text", "<cmd>Telescope live_grep<CR>"),
        b("n", "[N]  New file", "<cmd>enew<CR>"),
        b("e", "[E]  Explorer", "<cmd>NvimTreeOpen<CR>"),
        b("k", "[K]  Keys of this config", "<cmd>lua require('core.cheatsheets').doc('KEYS.md')()<CR>"),
        b("l", "[L]  Plugins (Lazy)", "<cmd>Lazy<CR>"),
        b("m", "[M]  Tools (Mason)", "<cmd>Mason<CR>"),
        b("c", "[C]  Health check", "<cmd>checkhealth<CR>"),
        b("q", "[Q]  Quit", "<cmd>qa<CR>"),
      }
      for _, btn in ipairs(dashboard.section.buttons.val) do
        btn.opts.hl = "AlphaButtons"
        btn.opts.hl_shortcut = "AlphaShortcut"
      end
      dashboard.section.footer.val = "C:\\NVIM> _"
      dashboard.section.footer.opts.hl = "AlphaFooter"
      require("alpha").setup(dashboard.opts)
      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyVimStarted",
        once = true,
        callback = function()
          local s = require("lazy").stats()
          dashboard.section.footer.val = string.format(
            "C:\\NVIM> _      %d plugins loaded in %.0f ms      640K ought to be enough for anybody",
            s.count,
            s.startuptime
          )
          pcall(vim.cmd.AlphaRedraw)
        end,
      })
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    config = function()
      local function lsp_names()
        local names = {}
        for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
          table.insert(names, c.name)
        end
        return #names > 0 and ("[" .. table.concat(names, " ") .. "]") or ""
      end
      require("lualine").setup({
        options = {
          theme = theme.lualine(vim.g.colors_name),
          icons_enabled = vim.g.have_nerd_font,
          component_separators = { left = "│", right = "│" },
          section_separators = { left = "", right = "" },
          globalstatus = true,
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff" },
          lualine_c = {
            { "filename", path = 1, symbols = { modified = "[+]", readonly = "[RO]" } },
            { "diagnostics", symbols = { error = "E", warn = "W", info = "I", hint = "H" } },
          },
          lualine_x = { lsp_names, "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },

  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          separator_style = "thin",
          show_buffer_close_icons = false,
          show_close_icon = false,
          show_buffer_icons = vim.g.have_nerd_font,
          diagnostics = "nvim_lsp",
          offsets = {
            { filetype = "NvimTree", text = "EXPLORER", highlight = "Directory", separator = true },
          },
        },
      })
      vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
      vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
      vim.keymap.set("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close buffer" })
      vim.keymap.set("n", "<leader>X", "<cmd>BufferLineCloseOthers<CR>", { desc = "Close other buffers" })
    end,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = "│", highlight = "IblIndent" },
      scope = { enabled = true, show_start = false, show_end = false, highlight = "IblScope" },
      exclude = { filetypes = { "alpha", "help", "lazy", "mason", "NvimTree" } },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "classic",
      delay = 400,
      icons = { mappings = false },
      win = { border = "single" },
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>k", group = "cheatsheets" },
        { "<leader>l", group = "lsp" },
        { "<leader>s", group = "splits" },
        { "<leader>u", group = "toggles" },
        { "<leader>a", group = "ai mentor" },
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeOpen", "NvimTreeFindFile" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Explorer" },
      { "<leader>E", "<cmd>NvimTreeFindFile<CR>", desc = "Show this file in explorer" },
    },
    opts = {
      view = { width = 32 },
      renderer = {
        group_empty = true,
        icons = {
          show = { file = vim.g.have_nerd_font, folder = vim.g.have_nerd_font, folder_arrow = true, git = true },
          glyphs = vim.g.have_nerd_font and {} or {
            folder = { arrow_closed = "+", arrow_open = "-" },
            git = { unstaged = "M", staged = "S", unmerged = "U", renamed = "R", untracked = "?", deleted = "D", ignored = "!" },
          },
        },
      },
      filters = { dotfiles = false, custom = { "^.git$" } },
      git = { ignore = false },
    },
  },
}
