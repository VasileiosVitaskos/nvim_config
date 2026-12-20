# Keys of this config

`<Space>` is the leader key. Press it and wait: a menu shows what comes next.
Inside nvim this file opens with `<Space>kk`; `q` closes it.

## Run code (terminal opens on the right)

| Key | What |
| :- | :- |
| `<Space>r` / `F6` | run this file (C and C++ are compiled first) |
| `<Space>R` / `F7` | run with arguments (asks for them) |
| `<Space>b` / `F5` | build only (C, C++, Haskell, OCaml) or syntax check (Python, Lua, Bash) |
| `<Space>m` | `make` in the nearest folder above that has a Makefile |
| `<Space>t` | a shell on the right, in the folder of this file |
| `<Space>T` | hide / show the run window |
| `q` | close the run window (in normal mode) |
| `Esc Esc` | leave terminal mode, to scroll or copy |
| `Ctrl-h` / `Ctrl-l` | jump between code and terminal |

The run window is reused: a new run replaces the old one.

| Language | Build | Run |
| :- | :- | :- |
| C | `gcc -std=c17 -Wall -Wextra -Wpedantic -g -O0 -fsanitize=address,undefined` | the binary |
| C++ | `g++ -std=c++23` with the same flags | the binary |
| Python | `py_compile` | nearest `.venv/bin/python`, else `python3` |
| Lua | `loadfile` | `nvim -l` |
| Bash | `bash -n` and `shellcheck` | `bash` |
| OCaml | `ocamlfind ocamlopt` | `ocaml` |
| Haskell | `ghc -O0` | `runghc` |

## Files and search

| Key | What |
| :- | :- |
| `<Space>e` | file explorer |
| `<Space>E` | show this file in the explorer |
| `<Space>ff` | find file by name |
| `<Space>fa` | find file, including hidden and ignored |
| `<Space>fg` | grep text in the project |
| `<Space>fw` | grep the word under the cursor |
| `<Space>f/` | search inside this file |
| `<Space>fb` | open buffers |
| `<Space>fr` | recent files |
| `<Space>fd` | diagnostics (errors, warnings) |
| `<Space>fs` / `<Space>fS` | symbols in file / in project |
| `<Space>fR` | references of the symbol under the cursor |
| `<Space>fk` | search all keymaps |
| `<Space>fh` | search Neovim help |
| `<Space>fc` | git commits |
| `<Space>fz` | resume the last search |

## Code (LSP)

| Key | What |
| :- | :- |
| `gd` | go to definition |
| `gD` | go to declaration |
| `gy` | go to type definition |
| `grr` | references |
| `gri` | implementation |
| `K` | documentation under the cursor |
| `<Space>ln` / `grn` | rename symbol |
| `<Space>la` / `gra` | code action (quick fix) |
| `<Space>lf` | format file |
| `<Space>ld` | show the diagnostic under the cursor |
| `[d` / `]d` | previous / next diagnostic |
| `<Space>lh` | inlay hints on / off |
| `<Space>lo` | switch between `.c` and `.h` (clangd) |
| `<Space>li` | LSP health |
| `Ctrl-s` (insert) | signature help |

## Completion (insert mode)

| Key | What |
| :- | :- |
| `Tab` / `Shift-Tab` | next / previous item; inside a snippet, next / previous field |
| `Enter` | accept |
| `Ctrl-Space` | open the menu, or the documentation |
| `Ctrl-e` | close the menu |

Snippets: type a prefix such as `main`, `for`, `mal` and pick it from the menu. Each language
cheatsheet (`<Space>h`) lists its prefixes.

## Buffers, windows, splits

| Key | What |
| :- | :- |
| `Tab` / `Shift-Tab` | next / previous buffer |
| `<Space>x` | close buffer |
| `<Space>X` | close the other buffers |
| `Ctrl-h j k l` | move between windows |
| `Ctrl-arrows` | resize window |
| `<Space>sv` / `<Space>sh` | split vertical / horizontal |
| `<Space>sc` / `<Space>so` | close window / keep only this one |
| `<Space>w` / `<Space>W` | save / save all |
| `<Space>Q` | quit all |

## Editing

| Key | What |
| :- | :- |
| `gcc` / `gc` (visual) | comment line / selection |
| `J` / `K` (visual) | move the selection down / up |
| `<` / `>` (visual) | indent, keep the selection |
| `<Space>p` (visual) | paste over without losing the clipboard |
| `ys{motion}{char}` | add surround: `ysiw"` puts quotes around a word |
| `ds{char}` / `cs{old}{new}` | delete / change surround |
| `za` / `zR` / `zM` | fold toggle / open all / close all |
| `Esc` | clear search highlight |

## Git

| Key | What |
| :- | :- |
| `]h` / `[h` | next / previous changed hunk |
| `<Space>gp` | preview hunk |
| `<Space>gs` / `<Space>gr` | stage / reset hunk |
| `<Space>gS` | stage file |
| `<Space>gb` | blame line |
| `<Space>gd` | diff this file |

## Cheatsheets

| Key | What |
| :- | :- |
| `<Space>h` | cheatsheet of the language of this file |
| `<Space>kk` | this file |
| `<Space>kn` | Neovim, Git, Linux |
| `<Space>kh` | network toolkit, 90s style |
| `<Space>ks` | SSH guide |
| `<Space>kc` `kx` `kp` `kl` `ko` `kH` `kb` | C, C++, Python, Lua, OCaml, Haskell, Bash |

## Toggles

| Key | What |
| :- | :- |
| `<Space>ut` | next theme: gruber (dark, plain), paper (white), phosphor (green CRT), gruvbox |
| `<Space>uf` | format on save on / off |
| `<Space>ud` | diagnostic messages on the cursor line only (default) / on every line |
| `<Space>uw` | wrap on / off |
| `<Space>un` | relative numbers on / off |
| `<Space>us` | spell check on / off |

## AI mentor (only when `nvim/.env` has `DEEPSEEK_API_KEY=...`)

| Key | What |
| :- | :- |
| `<Space>ai` | new chat |
| `<Space>af` | send the whole file |
| `<Space>as` (visual) | send the selection |
| `<Space>at` | show / hide chat |
| `<Space>ax` | delete chat |
