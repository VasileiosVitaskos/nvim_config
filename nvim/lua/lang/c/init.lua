return {
  filetypes = { "c" },
  parsers = { "c" },
  mason = { "clangd", "clang-format" },
  servers = {
    clangd = {
      cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
        "--header-insertion=never",
        "--function-arg-placeholders",
        "--fallback-style=llvm",
      },
    },
  },
  formatters = { c = { "clang_format" } },
  linters = { c = { "cppcheck" } },
  run = function(file, exe)
    return {
      build = "gcc -std=c17 -Wall -Wextra -Wpedantic -g -O0 -fsanitize=address,undefined "
        .. file
        .. " -o "
        .. exe
        .. " -lm",
      run = exe,
    }
  end,
}
