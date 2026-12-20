#!/usr/bin/env bash
set -euo pipefail

NVIM_VERSION="v0.12.7"
TREE_SITTER_VERSION="v0.27.3"
WIN32YANK_VERSION="v0.1.1"
NERD_FONT_VERSION="v3.4.0"
STEP_TIMEOUT="${STEP_TIMEOUT:-900}"
LOG="${XDG_CACHE_HOME:-$HOME/.cache}/nvim-config-install.log"

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="$HOME/.local/bin"
OPT="$HOME/.local/opt"

DO_APT=1
DO_FONT=1
DO_OCAML=0
DO_HASKELL=0

usage() {
  cat <<EOF
usage: ./install.sh [options]

  --no-apt     skip apt packages (no sudo needed)
  --no-font    skip the Nerd Font download
  --ocaml      also install OCaml (opam, ocaml-lsp-server, ocamlformat, utop)
  --haskell    also install Haskell (ghcup: GHC, cabal, HLS)
  -h, --help   this text

Safe to run again: it updates what is missing and skips the rest.
EOF
}

for arg in "$@"; do
  case "$arg" in
  --no-apt) DO_APT=0 ;;
  --no-font) DO_FONT=0 ;;
  --ocaml) DO_OCAML=1 ;;
  --haskell) DO_HASKELL=1 ;;
  -h | --help)
    usage
    exit 0
    ;;
  *)
    usage
    exit 1
    ;;
  esac
done

say() { printf '\033[1;36m[*]\033[0m %s\n' "$*"; }
ok() { printf '\033[1;32m[+]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }
die() {
  printf '\033[1;31m[x]\033[0m %s\n' "$*" >&2
  exit 1
}

banner() {
  printf '\033[1;37;44m'
  cat <<'EOF'
 ╔══════════════════════════════════════════════════════════╗
 ║   N V I M   C O N F I G   ·   S E T U P   P R O G R A M  ║
 ╚══════════════════════════════════════════════════════════╝
EOF
  printf '\033[0m\n'
}

is_wsl() { grep -qi microsoft /proc/version 2>/dev/null; }

download() {
  curl -fL --progress-bar --retry 3 --connect-timeout 20 -o "$2" "$1"
}

banner
[[ "$(uname -m)" == "x86_64" ]] || die "only x86_64 is supported by this script"
case "$(readlink -f "$REPO")/" in
"$(readlink -f "$HOME/.config/nvim" 2>/dev/null)"/*)
  die "this repo is inside ~/.config/nvim: clone it somewhere else (for example ~/nvim_config), that folder becomes a link to it"
  ;;
esac
[[ -f /etc/os-release ]] || die "cannot read /etc/os-release"
# shellcheck disable=SC1091
. /etc/os-release
say "system: ${PRETTY_NAME:-unknown}$(is_wsl && echo ' (WSL)')"
mkdir -p "$BIN" "$OPT" "$HOME/.config" "$(dirname "$LOG")"
: >"$LOG"

if [[ $DO_APT -eq 1 ]]; then
  say "apt packages (asks for your password once)"
  pkgs=(git curl wget unzip tar gzip build-essential gdb make cmake clang clangd clang-format clang-tidy
    cppcheck bear ripgrep fd-find python3 python3-venv python3-pip nodejs npm fontconfig)
  if ! is_wsl; then
    pkgs+=(xclip wl-clipboard)
  fi
  if [[ $DO_OCAML -eq 1 ]]; then
    pkgs+=(opam)
  fi
  if [[ $DO_HASKELL -eq 1 ]]; then
    pkgs+=(libffi-dev libgmp-dev libncurses-dev pkg-config)
  fi
  sudo apt-get update -qq
  sudo apt-get install -y -qq "${pkgs[@]}"
  ok "apt packages"
fi

for t in git curl tar unzip gcc make; do
  command -v "$t" >/dev/null || die "$t is missing (run without --no-apt, or install it)"
done

if command -v fdfind >/dev/null && ! command -v fd >/dev/null; then
  ln -sf "$(command -v fdfind)" "$BIN/fd"
fi

case ":$PATH:" in
*":$BIN:"*) ;;
*)
  export PATH="$BIN:$PATH"
  if ! grep -q 'HOME/.local/bin' "$HOME/.bashrc" 2>/dev/null; then
    # shellcheck disable=SC2016
    printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >>"$HOME/.bashrc"
    ok "added ~/.local/bin to PATH in ~/.bashrc"
  fi
  ;;
esac

NVIM_DIR="$OPT/nvim-$NVIM_VERSION"
if [[ ! -x "$NVIM_DIR/bin/nvim" ]]; then
  say "neovim $NVIM_VERSION"
  tmp=$(mktemp -d)
  download "https://github.com/neovim/neovim/releases/download/$NVIM_VERSION/nvim-linux-x86_64.tar.gz" "$tmp/nvim.tgz"
  tar -xzf "$tmp/nvim.tgz" -C "$tmp"
  rm -rf "$NVIM_DIR"
  mv "$tmp/nvim-linux-x86_64" "$NVIM_DIR"
  rm -rf "$tmp"
fi
ln -sfn "$NVIM_DIR/bin/nvim" "$BIN/nvim"
hash -r
if [[ "$(command -v nvim)" != "$BIN/nvim" ]]; then
  warn "another nvim comes first in PATH: $(command -v nvim). Remove it (for example: sudo apt remove neovim)"
fi
ok "$("$BIN/nvim" --version | head -1)"

ts_ok() { "$BIN/tree-sitter" --version >/dev/null 2>&1; }
if ! ts_ok || ! "$BIN/tree-sitter" --version | grep -q "${TREE_SITTER_VERSION#v}"; then
  say "tree-sitter CLI $TREE_SITTER_VERSION (builds the syntax parsers)"
  tmp=$(mktemp -d)
  if download "https://github.com/tree-sitter/tree-sitter/releases/download/$TREE_SITTER_VERSION/tree-sitter-linux-x64.gz" "$tmp/ts.gz"; then
    gunzip -c "$tmp/ts.gz" >"$BIN/tree-sitter"
    chmod +x "$BIN/tree-sitter"
  fi
  rm -rf "$tmp"
  if ! ts_ok; then
    if command -v cargo >/dev/null; then
      warn "the prebuilt tree-sitter does not run here (old glibc?), building it with cargo"
      cargo install --locked tree-sitter-cli --version "${TREE_SITTER_VERSION#v}" --root "$HOME/.local"
    else
      warn "tree-sitter does not run here and cargo is missing: highlighting falls back to the basic one"
      rm -f "$BIN/tree-sitter"
    fi
  fi
fi
ts_ok && ok "$("$BIN/tree-sitter" --version)"

if is_wsl; then
  if ! command -v win32yank.exe >/dev/null; then
    say "win32yank (clipboard between WSL and Windows)"
    tmp=$(mktemp -d)
    download "https://github.com/equalsraf/win32yank/releases/download/$WIN32YANK_VERSION/win32yank-x64.zip" "$tmp/w.zip"
    unzip -q -o "$tmp/w.zip" win32yank.exe -d "$tmp"
    install -m 755 "$tmp/win32yank.exe" "$BIN/win32yank.exe"
    rm -rf "$tmp"
  fi
  ok "clipboard: win32yank"
fi

FONT_DIR="$HOME/.local/share/fonts/JetBrainsMonoNerd"
if is_wsl; then
  warn "font: install 'JetBrainsMono Nerd Font' in Windows and pick it in Windows Terminal (see README)"
elif [[ $DO_FONT -eq 1 && ! -d "$FONT_DIR" ]]; then
  say "JetBrainsMono Nerd Font"
  tmp=$(mktemp -d)
  download "https://github.com/ryanoasis/nerd-fonts/releases/download/$NERD_FONT_VERSION/JetBrainsMono.zip" "$tmp/f.zip"
  mkdir -p "$FONT_DIR"
  unzip -q -o "$tmp/f.zip" '*.ttf' -d "$FONT_DIR"
  rm -rf "$tmp"
  fc-cache -f >/dev/null
  ok "font installed: pick 'JetBrainsMono Nerd Font Mono' in your terminal"
fi

if [[ $DO_OCAML -eq 1 ]]; then
  command -v opam >/dev/null || die "opam is missing (run without --no-apt)"
  say "OCaml toolchain through opam (takes a while the first time)"
  if [[ ! -d "$HOME/.opam" ]]; then
    if is_wsl; then
      opam init -y --disable-sandboxing --shell-setup
    else
      opam init -y --shell-setup
    fi
  fi
  eval "$(opam env)"
  opam install -y ocaml-lsp-server ocamlformat utop ocamlfind
  ok "ocaml: $(ocaml -version)"
fi

if [[ $DO_HASKELL -eq 1 ]]; then
  if ! command -v ghcup >/dev/null && [[ ! -x "$HOME/.ghcup/bin/ghcup" ]]; then
    say "Haskell toolchain through ghcup (takes a while)"
    curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org |
      BOOTSTRAP_HASKELL_NONINTERACTIVE=1 BOOTSTRAP_HASKELL_INSTALL_HLS=1 BOOTSTRAP_HASKELL_ADJUST_BASHRC=1 sh
  fi
  export PATH="$HOME/.ghcup/bin:$PATH"
  ok "haskell: $(ghc --numeric-version 2>/dev/null || echo 'open a new shell')"
fi

TARGET="$HOME/.config/nvim"
if [[ -L "$TARGET" && "$(readlink -f "$TARGET")" == "$REPO/nvim" ]]; then
  ok "config already linked: $TARGET -> $REPO/nvim"
else
  if [[ -e "$TARGET" || -L "$TARGET" ]]; then
    backup="$TARGET.bak-$(date +%Y%m%d-%H%M%S)"
    mv "$TARGET" "$backup"
    warn "old config moved to $backup"
  fi
  ln -s "$REPO/nvim" "$TARGET"
  ok "config linked: $TARGET -> $REPO/nvim"
fi

say "plugins (the exact versions in nvim/lazy-lock.json)"
timeout "$STEP_TIMEOUT" "$BIN/nvim" --headless "+Lazy! restore" "+Lazy! clean" +qa >>"$LOG" 2>&1 || warn "plugin restore did not finish, open nvim and run :Lazy restore"
say "language servers, formatters, linters (Mason)"
timeout "$STEP_TIMEOUT" "$BIN/nvim" --headless "+MasonToolsInstallSync" +qa >>"$LOG" 2>&1 || warn "Mason did not finish, open nvim and run :MasonToolsInstall"
if ts_ok; then
  say "syntax parsers"
  timeout "$STEP_TIMEOUT" "$BIN/nvim" --headless \
    "+lua require('nvim-treesitter').install(require('core.langs').parsers()):wait(840000)" +qa >>"$LOG" 2>&1 ||
    warn "parsers did not finish, open nvim and run :TSUpdate"
fi

echo
printf '\033[1;37;44m %-58s \033[0m\n' "READY."
echo "  start:     nvim"
echo "  keys:      <Space>kk inside nvim, or docs/KEYS.md"
echo "  check:     :checkhealth"
echo "  log:       $LOG"
if [[ ":$PATH:" != *":$BIN:"* ]] || ! grep -q 'HOME/.local/bin' "$HOME/.bashrc" 2>/dev/null; then
  echo "  open a new terminal so that ~/.local/bin is in PATH"
fi
