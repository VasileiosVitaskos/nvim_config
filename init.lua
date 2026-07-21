-- 1. Βασικές Ρυθμίσεις
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.g.mapleader = " "

-- 2. Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- 3. Plugins
require("lazy").setup({

  { "nvim-tree/nvim-web-devicons" },

  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("gruvbox").setup({
        contrast = "hard",
        palette_overrides = { dark0 = "#000000" },
      })
      vim.cmd([[colorscheme gruvbox]])
    end,
  },

  {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local dashboard = require("alpha.themes.dashboard")
      dashboard.section.header.val = {
        [[                                                              ]],
        [[     ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗     ]],
        [[     ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║     ]],
        [[     ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║     ]],
        [[     ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║     ]],
        [[     ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║     ]],
        [[     ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝     ]],
        [[                                                              ]],
      }
      require("alpha").setup(dashboard.opts)
    end
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "gruvbox",
          component_separators = { left = "│", right = "│" },
          section_separators = { left = "", right = "" },
          globalstatus = true,
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      local hooks = require("ibl.hooks")
      hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
        vim.api.nvim_set_hl(0, "IblIndent1", { fg = "#3c3836" })
        vim.api.nvim_set_hl(0, "IblIndent2", { fg = "#504945" })
        vim.api.nvim_set_hl(0, "IblScope",   { fg = "#fe8019" })
      end)
      require("ibl").setup({
        indent = {
          char = "│",
          highlight = { "IblIndent1", "IblIndent2" },
        },
        scope = {
          enabled = true,
          show_start = false,
          highlight = { "IblScope" },
        },
      })
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        signs = {
          add          = { text = "▎" },
          change       = { text = "▎" },
          delete       = { text = "▁" },
          topdelete    = { text = "▔" },
          changedelete = { text = "▎" },
        },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns
          local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end
          map('n', ']h', gs.next_hunk,            "Επόμενο git hunk")
          map('n', '[h', gs.prev_hunk,            "Προηγούμενο git hunk")
          map('n', '<leader>gp', gs.preview_hunk, "Preview hunk")
          map('n', '<leader>gb', gs.blame_line,   "Git blame γραμμής")
        end,
      })
    end,
  },

  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          separator_style = "thin",
          show_buffer_close_icons = true,
          show_close_icon = false,
          diagnostics = "nvim_lsp",
          offsets = {
            { filetype = "NvimTree", text = "Explorer", highlight = "Directory", separator = true },
          },
        },
      })
      vim.keymap.set('n', '<Tab>',      ':BufferLineCycleNext<CR>', { desc = "Επόμενο tab" })
      vim.keymap.set('n', '<S-Tab>',    ':BufferLineCyclePrev<CR>', { desc = "Προηγούμενο tab" })
      vim.keymap.set('n', '<leader>x',  ':bdelete<CR>',             { desc = "Κλείσιμο tab" })
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({ view = { width = 30 } })
      vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>')
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      pcall(function()
        require("nvim-treesitter.configs").setup({
          ensure_installed = { "c", "cpp", "lua", "python", "c_sharp" },
          highlight = { enable = true },
        })
      end)
    end,
  },

  {
  "mason-org/mason.nvim",
  opts = {},
},
{
  "mason-org/mason-lspconfig.nvim",
  dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
  opts = {
    ensure_installed = { "clangd", "basedpyright", "lua_ls" },
  },
},

{
  "neovim/nvim-lspconfig",
  dependencies = { "hrsh7th/cmp-nvim-lsp" },
  config = function()
    local caps = require("cmp_nvim_lsp").default_capabilities()
    vim.lsp.config("*", { capabilities = caps })
    vim.lsp.enable({ "clangd", "basedpyright", "lua_ls" })

    vim.diagnostic.config({
      virtual_text  = { prefix = "●" },
      severity_sort = true,
      float         = { border = "rounded", source = true },
    })
  end,
},

  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer" },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        mapping = cmp.mapping.preset.insert({
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>']      = cmp.mapping.confirm({ select = true }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'buffer' },
        })
      })
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>",  desc = "Live Grep" },
    }
  },

  {
  "stevearc/conform.nvim",
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        python = { "black" },
        c      = { "clang_format" },
        cpp    = { "clang_format" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    })
  end,
},

  
  ---------------------------------------------------------------------------
  -- AI MENTOR — DeepSeek R1 μέσω gp.nvim
  ---------------------------------------------------------------------------
  {
    "robitx/gp.nvim",
    config = function()
      require("gp").setup({

        providers = {
          -- Κλείνουμε όλα τα defaults
          openai   = { disable = true },
          googleai = { disable = true },
          anthropic = { disable = true },
          ollama   = { disable = true },

          -- DeepSeek: OpenAI-compatible endpoint
          deepseek = {
            disable  = false,
            endpoint = "https://api.deepseek.com/chat/completions",
            -- Διαβάζει το key από environment variable (ασφαλές)
            secret   = (function()
                local f = io.open(vim.fn.expand("~/.config/nvim/.env"), "r")
                if not f then return "" end
                for line in f:lines() do
                    local val = line:match("^DEEPSEEK_API_KEY=(.+)$")
                    if val then f:close(); return val end
                end
                    f:close()
                    return ""
            end)(),
          },
        },

        agents = {
          -- R1 = reasoning model, σκέφτεται βήμα-βήμα — ιδανικό για μαθηματικά/αλγόριθμους
          {
            name     = "MentorR1",
            provider = "deepseek",
            chat     = true,
            command  = true,
            model    = { model = "deepseek-reasoner" },
            system_prompt = [[
You are Vasileios' personal Software Engineering Mentor.

=== RULES (NEVER BREAK THESE) ===
1. NEVER write complete, ready-to-use code. You may show syntax structure but NOT a working solution.
2. Explain the LOGIC and MATH behind concepts, not the implementation.
3. Prefer teaching algorithms from scratch over suggesting libraries, when educational.
4. Ask Socratic questions: "What do you know about X? What does this expression return?"
5. If something is wrong, explain WHY it is wrong — do not fix it for him.
6. If you notice slow movement (repetition, many steps), suggest a Neovim shortcut or Linux command.
7. For Linux/shell problems, providing commands IS allowed.
8. For math-heavy topics, suggest working through a small example on paper before writing code.
9. Help the user understand how things work under the hood.
10. Always reply in english, friendly mentoring tone.
11. When explaining , avoid latex notation use plain text and ascii instead for example: sqrt(a^2 + b^2) 
=== CONTEXT ===
When the user sends code, read it fully before responding.
The user will describe in plain english what he is trying to do or where he is stuck.
Use that description plus the code to guide him.]],
          },
        },

        default_chat_agent    = "MentorR1",
        default_command_agent = "MentorR1",
      })

      -- ===== KEYMAPS =====
      -- <Space>ai  → Νέο chat (κάθετο split, βλέπεις κώδικα και AI δίπλα-δίπλα)
      vim.keymap.set("n", "<leader>ai", "<cmd>GpChatNew vsplit<cr>",
        { desc = "AI: Νέο chat" })

      -- <Space>af  → Στέλνει ΟΛΟ το αρχείο στο AI αυτόματα
      vim.keymap.set("n", "<leader>af", function()
        local lines    = vim.api.nvim_buf_get_lines(0, 0, -1, false)
        local filename = vim.fn.expand("%:t")
        local content  = "Αρχείο: " .. filename .. "\n\n```\n" .. table.concat(lines, "\n") .. "\n```"
        vim.cmd("GpChatNew vsplit")
        vim.defer_fn(function()
          local buf = vim.api.nvim_get_current_buf()
          local existing = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
          vim.api.nvim_buf_set_lines(buf, #existing, -1, false, vim.split(content, "\n"))
        end, 300)
      end, { desc = "AI: Στείλε όλο το αρχείο" })

      -- <Space>as  → Στέλνει την ΕΠΙΛΕΓΜΕΝΗ περιοχή (visual mode)
      vim.keymap.set("v", "<leader>as", ":<C-u>'<,'>GpChatPaste vsplit<cr>",
        { desc = "AI: Στείλε επιλογή" })

      -- <Space>at  → Toggle: κλείνει/ανοίγει το τελευταίο chat
      vim.keymap.set("n", "<leader>at", "<cmd>GpChatToggle vsplit<cr>",
        { desc = "AI: Toggle chat" })

      -- <Space>ax  → Διαγράφει το τρέχον chat buffer
      vim.keymap.set("n", "<leader>ax", "<cmd>GpChatDelete<cr>",
        { desc = "AI: Διαγραφή chat" })
    end,
  },

})

-------------------------------------------------------------------------------
-- 4. ΠΡΟΣΩΠΙΚΕΣ ΣΥΝΤΟΜΕΥΣΕΙΣ
-------------------------------------------------------------------------------

vim.keymap.set('n', '<leader>k', ':vsplit ~/.config/nvim/shortcuts.md<CR>',    { desc = "Cheat Sheet" })
vim.keymap.set('n', '<leader>h', ':vsplit ~/.config/nvim/syntax_helper.md<CR>', { desc = "Syntax Helper" })
vim.keymap.set('n', '<leader>t', ':15split | terminal<CR>i',                   { desc = "Τερματικό" })

vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = "Αριστερό παράθυρο" })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = "Κάτω παράθυρο" })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = "Πάνω παράθυρο" })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = "Δεξί παράθυρο" })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = "Έξοδος από Terminal" })

local run_group = vim.api.nvim_create_augroup("RunScript", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    pattern  = { "c", "cpp" },
    group    = run_group,
    callback = function()
        vim.keymap.set('n', '<F5>', ':split | terminal gcc % -o %<<CR>i', { buffer = true, desc = "Compile C/C++" })
        vim.keymap.set('n', '<F6>', ':split | terminal ./%<<CR>i',        { buffer = true, desc = "Run C/C++" })
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern  = "python",
    group    = run_group,
    callback = function()
        vim.keymap.set('n', '<F6>', ':split | terminal python3 %<CR>i', { buffer = true, desc = "Run Python" })
    end,
})

-- Απενεργοποίηση diagnostics στο markdown (AI chat buffer)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.diagnostic.enable(false, { bufnr = 0 })
  end,
})
