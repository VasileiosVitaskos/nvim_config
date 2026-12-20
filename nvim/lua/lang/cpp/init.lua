return {
  filetypes = { "cpp" },
  parsers = { "cpp" },
  formatters = { cpp = { "clang_format" } },
  run = function(file, exe)
    return {
      build = "g++ -std=c++23 -Wall -Wextra -Wpedantic -g -O0 -fsanitize=address,undefined "
        .. file
        .. " -o "
        .. exe,
      run = exe,
    }
  end,
}
