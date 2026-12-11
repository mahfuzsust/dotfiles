#!/usr/bin/env zsh
set -e

CARGO_BIN="${HOME}/.cargo/bin/rustc"

rust_installed() {
  command -v rustc >/dev/null 2>&1 && return 0
  [[ -x "$CARGO_BIN" ]] && return 0
  return 1
}

if rust_installed; then
  echo "Rust already installed: $(command -v rustc 2>/dev/null || print -r -- "$CARGO_BIN")"
  exit 0
fi

command -v curl >/dev/null 2>&1 || {
  echo "rustup: curl is required" >&2
  exit 1
}

echo "Installing Rust via rustup (https://rustup.rs/)…"
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

[[ -f "${HOME}/.cargo/env" ]] && source "${HOME}/.cargo/env"

if rust_installed; then
  rustc --version
  echo "Rust installed."
else
  echo "rustup: install finished but rustc not found on PATH" >&2
  exit 1
fi