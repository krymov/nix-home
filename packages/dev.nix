# Development tools — language runtimes, editors, and dev tooling.
{ pkgs }:

with pkgs; [
  # Editors (neovim managed via programs.neovim in home.nix)
  vim

  # Nix tooling
  cachix
  nix-direnv

  # Python
  python312
  uv
  ruff
  pipx
  python3Packages.virtualenv

  # Node.js
  nodejs_22
  pnpm
  typescript
  eslint
  prettier

  # Rust
  rustup
  cargo-edit
  cargo-watch
  cargo-make
  cargo-audit

  # Lean 4
  elan

  # Go
  go
  golangci-lint
  gopls
  delve

  # C/C++
  clang
  libiconv

  # Tree-sitter
  tree-sitter

  # Documentation / publishing
  typst
  pandoc
  texliveFull
  hugo
  poetry

  # Dev utilities
  herdr             # agent multiplexer (requires overlays/herdr.nix)
  hurl
  grex              # generate regex from examples
  gitleaks          # git secrets scanner
  infisical         # secrets management
  process-compose   # docker-compose-style local orchestration, no Docker
  watchexec         # run a command on file change
  difftastic        # syntax-aware structural diffs

  hyperfine         # benchmark CLI commands

  # Platform CLIs
  temporal-cli      # Temporal workflow management
  svix-cli          # Svix webhooks CLI

  # .NET (if needed)
  dotnet-sdk_8

  # Ethereum / blockchain dev
  go-ethereum
]
++ pkgs.lib.optionals pkgs.stdenv.isLinux [
  gcc               # on macOS, clang provides c++ (gcc conflicts)
]
