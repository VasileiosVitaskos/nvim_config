local M = {}

M.names = { "c", "cpp", "python", "lua", "ocaml", "haskell", "bash" }

M.extra_parsers = {
  "vim",
  "vimdoc",
  "query",
  "markdown",
  "markdown_inline",
  "json",
  "toml",
  "yaml",
  "make",
  "cmake",
  "diff",
  "gitcommit",
}

local cache

function M.all()
  if cache then
    return cache
  end
  cache = {}
  for _, name in ipairs(M.names) do
    local spec = require("lang." .. name)
    spec.name = name
    spec.dir = vim.fn.stdpath("config") .. "/lua/lang/" .. name
    table.insert(cache, spec)
  end
  return cache
end

function M.for_filetype(ft)
  for _, spec in ipairs(M.all()) do
    if vim.tbl_contains(spec.filetypes or {}, ft) then
      return spec
    end
  end
end

local function union(field)
  local seen, out = {}, {}
  for _, spec in ipairs(M.all()) do
    for _, item in ipairs(spec[field] or {}) do
      if not seen[item] then
        seen[item] = true
        table.insert(out, item)
      end
    end
  end
  return out
end

function M.mason()
  return union("mason")
end

function M.parsers()
  local out = union("parsers")
  for _, p in ipairs(M.extra_parsers) do
    if not vim.tbl_contains(out, p) then
      table.insert(out, p)
    end
  end
  return out
end

local function merge_maps(field)
  local out = {}
  for _, spec in ipairs(M.all()) do
    for key, value in pairs(spec[field] or {}) do
      out[key] = value
    end
  end
  return out
end

function M.servers()
  return merge_maps("servers")
end

function M.formatters()
  return merge_maps("formatters")
end

function M.linters()
  return merge_maps("linters")
end

return M
