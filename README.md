```text
 ╔══════════════════════════════════════════════════════════════════╗
 ║  ███╗   ██╗██╗   ██╗██╗███╗   ███╗     ██████╗ ███████╗ ██████╗  ║
 ║  ████╗  ██║██║   ██║██║████╗ ████║    ██╔════╝ ██╔════╝██╔════╝  ║
 ║  ██╔██╗ ██║██║   ██║██║██╔████╔██║    ██║      █████╗  ██║  ███╗ ║
 ║  ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║    ██║      ██╔══╝  ██║   ██║ ║
 ║  ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║    ╚██████╗ ██║     ╚██████╔╝ ║
 ║  ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝     ╚═════╝ ╚═╝      ╚═════╝  ║
 ╠══════════════════════════════════════════════════════════════════╣
 ║  one Neovim setup  ·  every machine  ·  C  C++  Python  Lua      ║
 ║  OCaml  Haskell  Bash  ·  Ubuntu, Pop!_OS, WSL                   ║
 ╚══════════════════════════════════════════════════════════════════╝
```

One repository, one command, the same editor on every machine. Same Neovim version, same
plugin versions, same keys. Clone it, run `./install.sh`, open `nvim`.

```text
C:\> DIR

 install.sh            sets up everything, safe to run again
 nvim\                 the config (linked to ~/.config/nvim)
   init.lua
   lazy-lock.json      exact plugin versions, shared by all machines
   colors\             gruber (dark, Tsoding style), paper (white), phosphor (green CRT)
   lua\core\           options, keys, runner, LSP, themes
   lua\plugins\        one file per group of plugins
   lua\lang\           ONE FOLDER PER LANGUAGE
     c\  cpp\  python\  lua\  ocaml\  haskell\  bash\
       init.lua        language server, formatter, linter, build and run commands
       snippets.json   snippets for that language
       cheatsheet.md   syntax and tools, opens with <Space>h
 docs\
   KEYS.md             every key of this config
   SSH.md              SSH from zero: keys, GitHub, servers, tunnels
   NETWORK.md          the 90s network toolkit: ping, dig, curl, nc, nmap...
   NVIM_GIT_LINUX.md   Neovim, Git and Linux basics (in Greek)
```

## Install

Works on Ubuntu 22.04 / 24.04, Pop!_OS 22.04 / 24.04 and Ubuntu under WSL2. x86_64 only.
On 22.04 the prebuilt `tree-sitter` needs a newer glibc; with Rust installed (`rustup`) the
script builds it with cargo instead.

```bash
git clone git@github.com:VasileiosVitaskos/nvim_config.git ~/nvim_config
cd ~/nvim_config
./install.sh
```

No SSH key yet? Clone with `https://github.com/VasileiosVitaskos/nvim_config.git`, or read
[docs/SSH.md](docs/SSH.md) first.

What `install.sh` does, step by step:

1. `apt` packages: compilers, gdb, clangd, clang-format, cppcheck, ripgrep, fd, Python venv, Node
2. Neovim **v0.12.7** into `~/.local/opt`, linked as `~/.local/bin/nvim`
3. `tree-sitter` CLI, which builds the syntax parsers
4. on WSL: `win32yank`, so copy and paste work between Neovim and Windows
5. on Pop!_OS / Ubuntu desktop: JetBrainsMono Nerd Font
6. moves any old `~/.config/nvim` to `~/.config/nvim.bak-<date>` and links this one
7. installs the plugins at the versions in `lazy-lock.json`
8. installs language servers, formatters and linters with Mason
9. builds the syntax parsers

Options:

| Option | What |
| :- | :- |
| `--no-apt` | no `sudo`: skips the apt step |
| `--no-font` | skips the font |
| `--ocaml` | also OCaml: opam, ocaml-lsp-server, ocamlformat, utop |
| `--haskell` | also Haskell: ghcup with GHC, cabal and HLS |

Then open a new terminal and run `nvim`. Inside, `:checkhealth` reports anything missing.

### WSL: the font

The font lives in Windows, not in WSL. Download
[JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases), open the zip,
select the `.ttf` files, right click, Install. Then Windows Terminal > Settings > Ubuntu >
Appearance > Font face > `JetBrainsMono Nerd Font Mono`.

No Nerd Font at all? Start with `NVIM_NERD_FONT=0 nvim`: icons turn into plain letters.

## Use

```text
 ┌──────────────── code ─────────────────┬──────── run window ────────┐
 │ int main(void) {                      │ C:\> gcc -std=c17 ...      │
 │   printf("hello %d\n", 42);           │ C:\> ./hello               │
 │   return 0;                           │ hello 42                   │
 │ }                                     │                            │
 │                                       │ [exit 0]  q closes         │
 └───────────────────────────────────────┴────────────────────────────┘
          <Space>r  build and run          <Space>b  build only
```

| Key | What |
| :- | :- |
| `<Space>r` | run this file in a terminal on the right (C / C++ get compiled first) |
| `<Space>R` | run with arguments |
| `<Space>b` | build only, or syntax check |
| `<Space>m` | `make` |
| `<Space>e` | file explorer |
| `<Space>ff` / `<Space>fg` | find file / grep text |
| `gd`, `K`, `grr`, `grn` | definition, docs, references, rename |
| `<Space>h` | cheatsheet of this language |
| `<Space>kk` | every key, see [docs/KEYS.md](docs/KEYS.md) |
| `<Space>ut` | next theme |

Press `<Space>` and wait: a menu shows every key that follows.

## Languages

| Language | Server | Format on save | Lint | Run |
| :- | :- | :- | :- | :- |
| C | clangd | clang-format | clang-tidy (in clangd) | gcc with ASan and UBSan |
| C++ | clangd | clang-format | clang-tidy (in clangd) | g++ C++23 with ASan and UBSan |
| Python | basedpyright | ruff | ruff | nearest `.venv`, else python3 |
| Lua | lua-language-server | stylua | lua-language-server | `nvim -l` |
| Bash | bash-language-server | shfmt | shellcheck | bash |
| OCaml | ocamllsp | ocamlformat | ocamllsp | ocaml |
| Haskell | haskell-language-server | ormolu | hlint (in HLS) | runghc |

Error messages show only on the line of the cursor; the rest of the file shows a letter in the
left column (`E`, `W`). `<Space>ud` switches to messages on every line. cppcheck is installed but
off; to turn it on, add `linters = { c = { "cppcheck" } }` in `nvim/lua/lang/c/init.lua`.

For C and C++ projects with more than one file, give clangd the flags: CMake with
`-DCMAKE_EXPORT_COMPILE_COMMANDS=ON`, or `bear -- make`, or a `compile_flags.txt` with one flag
per line.

Adding a language: copy one folder under `nvim/lua/lang/`, edit its `init.lua`, add its name to
`M.names` in `nvim/lua/core/langs.lua` and its snippets to `nvim/package.json`.

## Keep the machines in sync

```bash
cd ~/nvim_config
git pull
./install.sh --no-apt
```

The plugin versions come from `nvim/lazy-lock.json`, so every machine runs the same code.
To update plugins: `:Lazy update` on one machine, test, commit `lazy-lock.json`, pull on the others.

## Themes

`<Space>ut` cycles, and each machine remembers its choice.

| Theme | Looks like |
| :- | :- |
| `gruber` | dark and plain, the gruber-darker colours Tsoding uses in Emacs (default) |
| `paper` | white, with the colours of classic Vim on a light background |
| `phosphor` | an old green monochrome monitor |
| `gruvbox` | the previous setup, hard contrast, black background |

## AI mentor (optional)

Create `nvim/.env` with one line, `DEEPSEEK_API_KEY=...`. The file is in `.gitignore`. Without
it the AI plugin does not load at all.

## When something is off

| Problem | Fix |
| :- | :- |
| wrong Neovim version | `which nvim` must be `~/.local/bin/nvim`; remove the apt one: `sudo apt remove neovim` |
| boxes instead of icons | Nerd Font missing in the terminal, see above, or `NVIM_NERD_FONT=0` |
| no colours in a language | `:TSUpdate`, and check `tree-sitter --version` |
| no completion or errors | `:Mason` to see the tools, `:checkhealth vim.lsp` |
| copy to Windows does not work | `which win32yank.exe` |
| plugins differ between machines | `:Lazy restore` |

The install log is in `~/.cache/nvim-config-install.log`.
