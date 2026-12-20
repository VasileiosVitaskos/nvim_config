# Haskell cheatsheet
> `q` closes · `/word` searches · `<Space>r` run · `<Space>R` run with arguments · `<Space>b` build or check · `<Space>h` this sheet

## In this config

| What | How |
| :- | :- |
| Install | `./install.sh --haskell` (ghcup: GHC, cabal, HLS) |
| LSP | haskell-language-server, with hlint hints, starts only when it is installed |
| Format on save | ormolu when installed, otherwise the formatter of HLS |
| Build `<Space>b` | `ghc -O0` |
| Run `<Space>r` | `runghc file.hs` |

Snippets (type the prefix, pick it from the menu, `Tab` jumps to the next field):
`main`, `fn`, `data`, `rec`, `case`, `where`, `guard`, `iq`, `inst`, `lines`

---
## Basics
```haskell
x :: Int
x = 42

add :: Int -> Int -> Int        -- takes two Ints, gives an Int
add a b = a + b

main :: IO ()
main = do
  name <- getLine               -- <- runs an IO action
  let greeting = "hi " ++ name  -- let inside do
  putStrLn greeting
```

## Types
```haskell
data Shape = Circle Double | Rect Double Double deriving (Show, Eq)
area :: Shape -> Double
area (Circle r) = pi * r * r
area (Rect w h) = w * h

data Point = Point { px :: Double, py :: Double } deriving Show
p2 = p { py = 5 }               -- record update
```

## Lists and folds
```haskell
xs = [1, 2, 3]
ys = 0 : xs                     -- prepend
total = foldl (+) 0 xs
doubled = map (* 2) xs
evens = filter even [1 .. 10]
len [] = 0
len (_ : t) = 1 + len t
safeDiv _ 0 = Nothing
safeDiv a b = Just (a `div` b)
```

## Reading types
| Signature | Meaning |
| :- | :- |
| `a -> b` | function from a to b |
| `[a]` | list of a |
| `Maybe a` | a value or Nothing |
| `IO a` | an action that gives an a when run |
| `(Show a) => a -> String` | works for any a that can be shown |

## Tools
| Command | What |
| :- | :- |
| `ghci` | interactive; `:t expr` shows the type, `:l file.hs` loads, `:r` reloads |
| `runghc file.hs` | run a file |
| `cabal init`, `cabal run` | project |
| `ghcup tui` | manage GHC / HLS versions |
