# Bash cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| LSP | bash-language-server, with shellcheck inside |
| Format on save | shfmt |
| Check `<Space>b` | `bash -n` and `shellcheck` |
| Run `<Space>r` | `bash file.sh` |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`sb`, `usage`, `die`, `need`, `opts`, `for`, `read`, `if`, `case`, `fn`, `trap`, `color`, `curljson`

---
## Start every script like this
```bash
#!/usr/bin/env bash
set -euo pipefail    # stop on error, on unset variable, on failed pipe
```

## Variables and quoting
```bash
name="world"                 # no spaces around =
echo "hello $name"           # double quotes expand, single quotes do not
echo "${name}s"              # braces when text follows
files=(a.txt b.txt)          # array
echo "${files[@]}"           # all elements, each quoted
echo "${#files[@]}"          # count
out=$(ls | wc -l)            # command output into a variable
echo "${var:-default}"       # default when unset or empty
```
Always quote variables: `"$file"`. A file name with a space breaks `$file`.

## Tests
| Test | True when |
| :- | :- |
| `[[ -f p ]]` | p is a file |
| `[[ -d p ]]` | p is a directory |
| `[[ -z "$s" ]]` | s is empty |
| `[[ "$a" == "$b" ]]` | strings equal |
| `(( n > 3 ))` | arithmetic compare |
| `command -v git >/dev/null` | git is installed |

## Loops
```bash
for f in *.csv; do echo "$f"; done
for i in {1..10}; do echo "$i"; done
while IFS= read -r line; do echo "$line"; done < file.txt
```

## Redirection
| Form | What |
| :- | :- |
| `cmd > f` | stdout to file (overwrite) |
| `cmd >> f` | append |
| `cmd 2> f` | stderr to file |
| `cmd > f 2>&1` | both to file |
| `cmd < f` | file as stdin |
| `cmd1 \| cmd2` | pipe |
| `cmd <<'EOF' ... EOF` | here document, no expansion |

## Exit codes
`$?` is the exit code of the last command; 0 means success. `cmd && next` runs next only on success, `cmd || fallback` only on failure.
