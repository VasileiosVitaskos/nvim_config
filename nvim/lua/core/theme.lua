local M = {}

M.themes = { "gruber", "paper", "phosphor", "gruvbox" }

M.palettes = {
  gruber = {
    bg = "#181818",
    bg2 = "#282828",
    panel = "#101010",
    fg = "#E4E4EF",
    bright = "#F4F4FF",
    dim = "#CC8C3C",
    faint = "#52494E",
    kw = "#FFDD33",
    type = "#95A99F",
    str = "#73C936",
    num = "#E4E4EF",
    pre = "#95A99F",
    func = "#96A6C8",
    special = "#FFDD33",
    sel_bg = "#484848",
    sel_fg = "#F4F4FF",
    search_bg = "#565F73",
    search_fg = "#FFFFFF",
    menu_bg = "#282828",
    menu_fg = "#E4E4EF",
    menu_sel_bg = "#453D41",
    menu_sel_fg = "#FFDD33",
    bar_bg = "#282828",
    bar_fg = "#E4E4EF",
    border = "#453D41",
    err = "#F43841",
    warn = "#FFDD33",
    info = "#96A6C8",
    hint = "#95A99F",
    add = "#73C936",
    change = "#FFDD33",
    delete = "#F43841",
    bold_kw = true,
  },
  paper = {
    light = true,
    bg = "#FFFFFF",
    bg2 = "#F0F0EC",
    panel = "#F4F4F0",
    fg = "#000000",
    bright = "#000000",
    dim = "#0000C0",
    faint = "#9A9A9A",
    kw = "#A52A2A",
    type = "#2E8B57",
    str = "#B000B0",
    num = "#B000B0",
    pre = "#A020F0",
    func = "#008B8B",
    special = "#6A5ACD",
    sel_bg = "#C8D7F0",
    sel_fg = "#000000",
    search_bg = "#FFFF00",
    search_fg = "#000000",
    menu_bg = "#EAEAEA",
    menu_fg = "#000000",
    menu_sel_bg = "#C8D7F0",
    menu_sel_fg = "#000000",
    bar_bg = "#202020",
    bar_fg = "#FFFFFF",
    border = "#808080",
    err = "#D00000",
    warn = "#B05000",
    info = "#0060C0",
    hint = "#808080",
    add = "#008000",
    change = "#0000C0",
    delete = "#D00000",
    bold_kw = true,
  },
  phosphor = {
    bg = "#030A03",
    bg2 = "#0A1F0D",
    panel = "#061206",
    fg = "#33FF66",
    bright = "#B6FFC8",
    dim = "#1F8A3F",
    faint = "#145A28",
    kw = "#7DFF9E",
    type = "#5CFFB0",
    str = "#C8FF7A",
    num = "#E6FF99",
    pre = "#5CFFB0",
    func = "#B6FFC8",
    special = "#FFCC33",
    sel_bg = "#1F6F35",
    sel_fg = "#E8FFE8",
    search_bg = "#33FF66",
    search_fg = "#000000",
    menu_bg = "#0A1F0D",
    menu_fg = "#33FF66",
    menu_sel_bg = "#33FF66",
    menu_sel_fg = "#000000",
    bar_bg = "#0F3A1A",
    bar_fg = "#7DFF9E",
    border = "#1F8A3F",
    err = "#FF4444",
    warn = "#FFCC33",
    info = "#5CFFB0",
    hint = "#1F8A3F",
    add = "#33FF66",
    change = "#C8FF7A",
    delete = "#FF4444",
    bold_kw = true,
  },
}

function M.load(name)
  local p = M.palettes[name]
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.background = p.light and "light" or "dark"
  vim.g.colors_name = name

  local hl = function(group, spec)
    vim.api.nvim_set_hl(0, group, spec)
  end
  local link = function(group, target)
    vim.api.nvim_set_hl(0, group, { link = target })
  end

  hl("Normal", { fg = p.fg, bg = p.bg })
  hl("NormalNC", { fg = p.fg, bg = p.bg })
  hl("NormalFloat", { fg = p.bright, bg = p.panel })
  hl("FloatBorder", { fg = p.border, bg = p.panel })
  hl("FloatTitle", { fg = p.bar_fg, bg = p.bar_bg, bold = true })
  hl("Cursor", { fg = p.bg, bg = p.fg })
  hl("CursorLine", { bg = p.bg2 })
  hl("CursorColumn", { bg = p.bg2 })
  hl("ColorColumn", { bg = p.bg2 })
  hl("CursorLineNr", { fg = p.bright, bold = true })
  hl("LineNr", { fg = p.faint })
  hl("SignColumn", { bg = p.bg })
  hl("FoldColumn", { fg = p.faint, bg = p.bg })
  hl("Folded", { fg = p.dim, bg = p.bg2 })
  hl("VertSplit", { fg = p.border, bg = p.bg })
  hl("WinSeparator", { fg = p.border, bg = p.bg })
  hl("EndOfBuffer", { fg = p.bg })
  hl("NonText", { fg = p.faint })
  hl("Whitespace", { fg = p.faint })
  hl("SpecialKey", { fg = p.faint })
  hl("Visual", { fg = p.sel_fg, bg = p.sel_bg })
  hl("Search", { fg = p.search_fg, bg = p.search_bg })
  hl("IncSearch", { fg = p.bg, bg = p.bright })
  hl("CurSearch", { fg = p.bg, bg = p.bright, bold = true })
  hl("Substitute", { fg = p.bg, bg = p.special })
  hl("MatchParen", { fg = p.bg, bg = p.num, bold = true })
  hl("StatusLine", { fg = p.bar_fg, bg = p.bar_bg })
  hl("StatusLineNC", { fg = p.dim, bg = p.panel })
  hl("TabLine", { fg = p.bar_fg, bg = p.bar_bg })
  hl("TabLineFill", { bg = p.panel })
  hl("TabLineSel", { fg = p.menu_sel_fg, bg = p.menu_sel_bg, bold = true })
  hl("WinBar", { fg = p.bright, bg = p.bg })
  hl("Pmenu", { fg = p.menu_fg, bg = p.menu_bg })
  hl("PmenuSel", { fg = p.menu_sel_fg, bg = p.menu_sel_bg, bold = true })
  hl("PmenuSbar", { bg = p.menu_bg })
  hl("PmenuThumb", { bg = p.bright })
  hl("PmenuKind", { fg = p.menu_fg, bg = p.menu_bg, bold = true })
  hl("PmenuExtra", { fg = p.menu_fg, bg = p.menu_bg })
  hl("WildMenu", { fg = p.menu_sel_fg, bg = p.menu_sel_bg })
  hl("Title", { fg = p.bright, bold = true })
  hl("Directory", { fg = p.type, bold = true })
  hl("Question", { fg = p.type })
  hl("MoreMsg", { fg = p.type })
  hl("ModeMsg", { fg = p.bright, bold = true })
  hl("ErrorMsg", { fg = p.bright, bg = p.err, bold = true })
  hl("WarningMsg", { fg = p.warn, bold = true })
  hl("QuickFixLine", { bg = p.bg2, bold = true })
  hl("SpellBad", { undercurl = true, sp = p.err })
  hl("SpellCap", { undercurl = true, sp = p.warn })

  hl("Comment", { fg = p.dim })
  hl("Constant", { fg = p.num })
  hl("String", { fg = p.str })
  hl("Character", { fg = p.str })
  hl("Number", { fg = p.num })
  hl("Boolean", { fg = p.num, bold = true })
  hl("Float", { fg = p.num })
  hl("Identifier", { fg = p.fg })
  hl("Function", { fg = p.func, bold = true })
  hl("Statement", { fg = p.kw, bold = p.bold_kw })
  hl("Keyword", { fg = p.kw, bold = p.bold_kw })
  hl("Conditional", { fg = p.kw, bold = p.bold_kw })
  hl("Repeat", { fg = p.kw, bold = p.bold_kw })
  hl("Label", { fg = p.kw })
  hl("Exception", { fg = p.special, bold = true })
  hl("Operator", { fg = p.fg })
  hl("PreProc", { fg = p.pre })
  hl("Include", { fg = p.pre })
  hl("Define", { fg = p.pre })
  hl("Macro", { fg = p.pre })
  hl("PreCondit", { fg = p.pre })
  hl("Type", { fg = p.type })
  hl("StorageClass", { fg = p.type, bold = true })
  hl("Structure", { fg = p.type, bold = true })
  hl("Typedef", { fg = p.type })
  hl("Special", { fg = p.special })
  hl("SpecialChar", { fg = p.special })
  hl("Delimiter", { fg = p.fg })
  hl("Tag", { fg = p.type })
  hl("Underlined", { fg = p.type, underline = true })
  hl("Error", { fg = p.bright, bg = p.err })
  hl("Todo", { fg = p.bg, bg = p.fg, bold = true })

  link("@variable", "Identifier")
  link("@variable.builtin", "Special")
  link("@variable.parameter", "Identifier")
  link("@variable.member", "Identifier")
  link("@property", "Identifier")
  link("@constant", "Constant")
  link("@constant.builtin", "Constant")
  link("@constant.macro", "Macro")
  link("@module", "Type")
  link("@string", "String")
  link("@string.escape", "SpecialChar")
  link("@character", "Character")
  link("@number", "Number")
  link("@boolean", "Boolean")
  link("@type", "Type")
  link("@type.builtin", "Type")
  link("@function", "Function")
  link("@function.builtin", "Function")
  link("@function.call", "Function")
  link("@function.method.call", "Function")
  link("@constructor", "Type")
  link("@keyword", "Keyword")
  link("@keyword.return", "Keyword")
  link("@keyword.function", "Keyword")
  link("@keyword.import", "Include")
  link("@keyword.directive", "PreProc")
  link("@operator", "Operator")
  link("@punctuation", "Delimiter")
  link("@punctuation.bracket", "Delimiter")
  link("@punctuation.delimiter", "Delimiter")
  link("@comment", "Comment")
  link("@comment.todo", "Todo")
  link("@markup.heading", "Title")
  link("@markup.strong", "Title")
  link("@markup.raw", "String")
  link("@markup.link", "Underlined")
  link("@markup.list", "Special")
  hl("@markup.italic", { italic = true })

  hl("DiagnosticError", { fg = p.err })
  hl("DiagnosticWarn", { fg = p.warn })
  hl("DiagnosticInfo", { fg = p.info })
  hl("DiagnosticHint", { fg = p.hint })
  hl("DiagnosticOk", { fg = p.add })
  hl("DiagnosticUnderlineError", { undercurl = true, sp = p.err })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = p.warn })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = p.info })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = p.hint })
  hl("DiagnosticVirtualTextError", { fg = p.err, bg = p.bg2 })
  hl("DiagnosticVirtualTextWarn", { fg = p.warn, bg = p.bg2 })
  hl("DiagnosticVirtualTextInfo", { fg = p.info, bg = p.bg2 })
  hl("DiagnosticVirtualTextHint", { fg = p.hint, bg = p.bg2 })
  hl("LspReferenceText", { bg = p.bg2 })
  hl("LspReferenceRead", { bg = p.bg2 })
  hl("LspReferenceWrite", { bg = p.bg2, underline = true })
  hl("LspInlayHint", { fg = p.faint, italic = true })
  hl("LspSignatureActiveParameter", { fg = p.menu_sel_fg, bg = p.menu_sel_bg, bold = true })

  hl("DiffAdd", { fg = p.add, bg = p.bg2 })
  hl("DiffChange", { fg = p.change, bg = p.bg2 })
  hl("DiffDelete", { fg = p.delete, bg = p.bg2 })
  hl("DiffText", { fg = p.bg, bg = p.change })
  hl("Added", { fg = p.add })
  hl("Changed", { fg = p.change })
  hl("Removed", { fg = p.delete })
  hl("GitSignsAdd", { fg = p.add })
  hl("GitSignsChange", { fg = p.change })
  hl("GitSignsDelete", { fg = p.delete })

  hl("TelescopeBorder", { fg = p.border, bg = p.panel })
  hl("TelescopeNormal", { fg = p.bright, bg = p.panel })
  hl("TelescopeTitle", { fg = p.bar_fg, bg = p.bar_bg, bold = true })
  hl("TelescopeSelection", { fg = p.menu_sel_fg, bg = p.menu_sel_bg, bold = true })
  hl("TelescopeMatching", { fg = p.special, bold = true })
  hl("WhichKey", { fg = p.special, bold = true })
  hl("WhichKeyGroup", { fg = p.type })
  hl("WhichKeyDesc", { fg = p.bright })
  hl("WhichKeyNormal", { bg = p.panel })
  hl("NvimTreeNormal", { fg = p.fg, bg = p.panel })
  hl("NvimTreeFolderName", { fg = p.type })
  hl("NvimTreeOpenedFolderName", { fg = p.type, bold = true })
  hl("NvimTreeRootFolder", { fg = p.bar_fg, bg = p.bar_bg, bold = true })
  hl("NvimTreeWinSeparator", { fg = p.border, bg = p.bg })
  hl("IblIndent", { fg = p.faint, nocombine = true })
  hl("IblScope", { fg = p.special, nocombine = true })
  hl("BlinkCmpMenu", { fg = p.menu_fg, bg = p.menu_bg })
  hl("BlinkCmpMenuBorder", { fg = p.border, bg = p.menu_bg })
  hl("BlinkCmpMenuSelection", { fg = p.menu_sel_fg, bg = p.menu_sel_bg, bold = true })
  hl("BlinkCmpLabelMatch", { fg = p.special, bold = true })
  hl("BlinkCmpDoc", { fg = p.bright, bg = p.panel })
  hl("BlinkCmpDocBorder", { fg = p.border, bg = p.panel })
  hl("BlinkCmpSignatureHelp", { fg = p.bright, bg = p.panel })
  hl("BlinkCmpSignatureHelpBorder", { fg = p.border, bg = p.panel })
  hl("AlphaHeader", { fg = p.type, bold = true })
  hl("AlphaButtons", { fg = p.bright })
  hl("AlphaShortcut", { fg = p.special, bold = true })
  hl("AlphaFooter", { fg = p.dim })

  local term = {
    "#000000", p.err, p.add, p.fg, p.faint, p.num, p.type, p.dim,
    "#555555", p.err, p.add, p.fg, p.faint, p.num, p.type, p.bright,
  }
  for i, c in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = c
  end
end

function M.lualine(name)
  local p = M.palettes[name]
  if not p then
    return name == "gruvbox" and "gruvbox" or "auto"
  end
  local section = function(bg, fg)
    return {
      a = { fg = fg, bg = bg, gui = "bold" },
      b = { fg = p.bar_fg, bg = p.bar_bg },
      c = { fg = p.bar_fg, bg = p.bar_bg },
    }
  end
  return {
    normal = section(p.type, p.bg),
    insert = section(p.add, p.bg),
    visual = section(p.num, p.bg),
    replace = section(p.err, p.bright),
    command = section(p.fg, p.bg),
    terminal = section(p.warn, p.bg),
    inactive = {
      a = { fg = p.dim, bg = p.panel },
      b = { fg = p.dim, bg = p.panel },
      c = { fg = p.dim, bg = p.panel },
    },
  }
end

local function state_file()
  return vim.fn.stdpath("state") .. "/theme"
end

function M.saved()
  local f = io.open(state_file(), "r")
  if not f then
    return M.themes[1]
  end
  local name = f:read("*l")
  f:close()
  if name and vim.tbl_contains(M.themes, name) then
    return name
  end
  return M.themes[1]
end

function M.set(name)
  vim.cmd.colorscheme(name)
  local f = io.open(state_file(), "w")
  if f then
    f:write(name .. "\n")
    f:close()
  end
  local ok, lualine = pcall(require, "lualine")
  if ok then
    local cfg = lualine.get_config()
    cfg.options.theme = M.lualine(name)
    lualine.setup(cfg)
  end
end

function M.cycle()
  local current = vim.g.colors_name
  local idx = 1
  for i, n in ipairs(M.themes) do
    if n == current then
      idx = i
    end
  end
  local next_name = M.themes[idx % #M.themes + 1]
  M.set(next_name)
  vim.notify("theme: " .. next_name)
end

return M
