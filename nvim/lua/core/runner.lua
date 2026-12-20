local langs = require("core.langs")

local M = {}

local term = { buf = nil, win = nil }

local function close()
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_close(term.win, true)
  end
  if term.buf and vim.api.nvim_buf_is_valid(term.buf) then
    vim.api.nvim_buf_delete(term.buf, { force = true })
  end
  term.win, term.buf = nil, nil
end

local function open(cmd, cwd)
  close()
  vim.cmd("botright vsplit")
  term.win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_width(term.win, math.max(40, math.floor(vim.o.columns * 0.42)))
  term.buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_win_set_buf(term.win, term.buf)
  vim.fn.jobstart({ vim.o.shell, "-c", cmd }, { term = true, cwd = cwd })
  vim.keymap.set("n", "q", close, { buffer = term.buf, desc = "Close run window" })
  vim.cmd("startinsert")
end

local function banner(text)
  return "printf '\\033[1;33mC:\\\\> %s\\033[0m\\n' " .. vim.fn.shellescape(text)
end

local function footer()
  return "s=$?; printf '\\n\\033[1;36m[exit %d]  q closes this window\\033[0m\\n' $s"
end

local function current()
  local path = vim.api.nvim_buf_get_name(0)
  if path == "" then
    vim.notify("Save the file first", vim.log.levels.WARN)
    return
  end
  local spec = langs.for_filetype(vim.bo.filetype)
  if not spec or not spec.run then
    vim.notify("No runner for filetype '" .. vim.bo.filetype .. "'", vim.log.levels.WARN)
    return
  end
  if vim.bo.modified then
    vim.cmd("silent write")
  end
  local outdir = vim.fn.stdpath("cache") .. "/run"
  vim.fn.mkdir(outdir, "p")
  local exe = outdir .. "/" .. vim.fn.fnamemodify(path, ":t"):gsub("%.", "_")
  local cmds = spec.run(vim.fn.shellescape(path), vim.fn.shellescape(exe), path)
  return cmds, vim.fn.fnamemodify(path, ":h")
end

function M.run(args)
  local cmds, cwd = current()
  if not cmds then
    return
  end
  local run = cmds.run .. (args and args ~= "" and (" " .. args) or "")
  local parts = {}
  local needs_build = cmds.run:find(vim.fn.stdpath("cache"), 1, true) ~= nil
  if needs_build then
    table.insert(parts, banner(cmds.build))
    table.insert(parts, cmds.build .. " && { " .. banner(run) .. "; " .. run .. "; }")
  else
    table.insert(parts, banner(run))
    table.insert(parts, run)
  end
  open(table.concat(parts, "; ") .. "; " .. footer(), cwd)
end

function M.build()
  local cmds, cwd = current()
  if not cmds then
    return
  end
  open(banner(cmds.build) .. "; " .. cmds.build .. "; " .. footer(), cwd)
end

function M.run_with_args()
  vim.ui.input({ prompt = "args: " }, function(input)
    if input then
      M.run(input)
    end
  end)
end

function M.make()
  local start = vim.api.nvim_buf_get_name(0)
  start = start ~= "" and vim.fs.dirname(start) or vim.uv.cwd()
  local mk = vim.fs.find({ "Makefile", "makefile", "GNUmakefile" }, { upward = true, path = start })[1]
  if not mk then
    vim.notify("No Makefile above this file", vim.log.levels.WARN)
    return
  end
  if vim.bo.modified then
    vim.cmd("silent write")
  end
  open(banner("make") .. "; make; " .. footer(), vim.fs.dirname(mk))
end

function M.shell()
  local start = vim.api.nvim_buf_get_name(0)
  open(vim.o.shell, start ~= "" and vim.fs.dirname(start) or vim.uv.cwd())
end

function M.toggle()
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_hide(term.win)
    term.win = nil
  elseif term.buf and vim.api.nvim_buf_is_valid(term.buf) then
    vim.cmd("botright vsplit")
    term.win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_buf(term.win, term.buf)
    vim.api.nvim_win_set_width(term.win, math.max(40, math.floor(vim.o.columns * 0.42)))
  else
    vim.notify("Nothing has run yet", vim.log.levels.INFO)
  end
end

function M.setup()
  local map = vim.keymap.set
  map("n", "<leader>r", M.run, { desc = "Run this file (right terminal)" })
  map("n", "<leader>R", M.run_with_args, { desc = "Run with arguments" })
  map("n", "<leader>b", M.build, { desc = "Build / check only" })
  map("n", "<leader>m", M.make, { desc = "make (nearest Makefile)" })
  map("n", "<leader>t", M.shell, { desc = "Shell (right terminal)" })
  map("n", "<leader>T", M.toggle, { desc = "Show / hide run window" })
  map("n", "<F5>", M.build, { desc = "Build" })
  map("n", "<F6>", M.run, { desc = "Run" })
  map("n", "<F7>", M.run_with_args, { desc = "Run with arguments" })
end

return M
