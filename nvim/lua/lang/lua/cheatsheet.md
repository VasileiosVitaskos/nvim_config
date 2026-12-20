# Lua cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| LSP | lua-language-server, knows the Neovim API |
| Format on save | stylua |
| Check `<Space>b` | `loadfile` through Neovim |
| Run `<Space>r` | `nvim -l file.lua` (Neovim's own LuaJIT, nothing else to install) |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`fn`, `mod`, `req`, `ip`, `pa`, `if`, `map`, `au`, `pi`, `plug`

---
## Basics
```lua
local x = 10              -- local always; globals only on purpose
local s = "text" .. x     -- .. joins strings
local t = { 1, 2, 3 }     -- tables are arrays AND maps
local m = { a = 1, ["b c"] = 2 }
print(#t)                 -- length of the array part: 3
print(t[1])               -- arrays start at 1
```

## Control flow
```lua
if x > 5 then ... elseif x == 5 then ... else ... end
for i = 1, 10 do ... end          -- 1..10 inclusive
for i = 10, 1, -1 do ... end      -- counting down
for i, v in ipairs(t) do ... end  -- array part, in order
for k, v in pairs(m) do ... end   -- every key, no order
while cond do ... end
repeat ... until cond
```

## Functions and modules
```lua
local function add(a, b) return a + b end
local function many() return 1, 2 end   -- multiple returns
local a, b = many()
local M = {}
function M.hello() print("hi") end
return M                                  -- file lua/foo.lua -> require("foo")
```

## Gotchas
| What | Why |
| :- | :- |
| `~=` | not equal |
| `nil` and `false` | the only false values; `0` and `""` are true |
| `a and b or c` | the ternary idiom, breaks when b is false |
| `t[#t + 1] = v` | append |
| `string.format("%5.2f", x)` | printf |
| `vim.inspect(t)` | print a table in Neovim |

## Neovim API that comes up often
```lua
vim.keymap.set("n", "<leader>z", function() print("z") end, { desc = "z" })
vim.api.nvim_create_autocmd("BufWritePost", { pattern = "*.c", callback = function() end })
vim.opt.number = true
vim.fn.expand("%:p")       -- full path of this file
vim.notify("message")
```
