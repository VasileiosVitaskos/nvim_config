# OCaml cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| Install | `./install.sh --ocaml` (opam, ocaml-lsp-server, ocamlformat, utop) |
| LSP | ocamllsp, starts only when it is installed |
| Format on save | ocamlformat (needs a `.ocamlformat` file in the project, even an empty one) |
| Build `<Space>b` | `ocamlfind ocamlopt -package str,unix -linkpkg` |
| Run `<Space>r` | `ocaml file.ml` (as a script) |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`main`, `let`, `rec`, `match`, `type`, `rec_t`, `mod`, `pf`, `fold`, `lines`

---
## Basics
```ocaml
let x = 42                     (* immutable binding *)
let f a b = a + b              (* function: no parentheses, no commas *)
let g = fun x -> x * 2         (* anonymous function *)
let () = Printf.printf "%d\n" (f 1 2)
let s = "a" ^ "b"              (* string concat *)
let r = ref 0                  (* mutable cell *)
let () = r := !r + 1           (* := sets, ! reads *)
```
`+ - * /` are for int, `+. -. *. /.` are for float. No silent conversion: `float_of_int`, `int_of_float`.

## Types
```ocaml
type shape = Circle of float | Rect of float * float
type point = { x : float; y : float }
let area = function
  | Circle r -> 3.14159 *. r *. r
  | Rect (w, h) -> w *. h
let p = { x = 1.0; y = 2.0 }
let p2 = { p with y = 5.0 }
```

## Lists, options, recursion
```ocaml
let xs = [1; 2; 3]                      (* semicolons, not commas *)
let ys = 0 :: xs                        (* prepend *)
let total = List.fold_left ( + ) 0 xs
let doubled = List.map (fun x -> x * 2) xs
let rec len = function [] -> 0 | _ :: t -> 1 + len t
let safe_div a b = if b = 0 then None else Some (a / b)
match safe_div 1 0 with Some v -> v | None -> -1
```

## Tools
| Command | What |
| :- | :- |
| `utop` | interactive top level, much nicer than `ocaml` |
| `ocaml file.ml` | run a script |
| `dune init project name` | new project; `dune build`, `dune exec name` |
| `opam install pkg` | install a library |
| `eval $(opam env)` | load the opam switch in this shell |
