return {
  filetypes = { "ocaml" },
  parsers = { "ocaml", "ocaml_interface" },
  servers = { ocamllsp = {} },
  formatters = { ocaml = { "ocamlformat" } },
  run = function(file, exe)
    return {
      build = "ocamlfind ocamlopt -package str,unix -linkpkg " .. file .. " -o " .. exe,
      run = "ocaml " .. file,
    }
  end,
}
