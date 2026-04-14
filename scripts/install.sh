#!/usr/bin/env bash
# Install all Neovim plugins by cloning into pack/plugins/start/
# Run from the repo root: bash scripts/install.sh
# Idempotent — skips any plugin that is already cloned.

set -e

START="pack/plugins/start"

clone() {
  local url="$1"
  local name="$2"
  local dir="$START/$name"
  if [ -d "$dir" ]; then
    echo "  skip  $name (already installed)"
  else
    echo "  clone $name"
    git clone --depth=1 "$url" "$dir"
  fi
}

echo "Installing Neovim plugins into $START/ ..."
echo ""

# Fuzzy finder + utilities
clone https://github.com/folke/snacks.nvim                     snacks.nvim

# Markdown rendering
clone https://github.com/MeanderingProgrammer/render-markdown.nvim render-markdown.nvim

# File tree
clone https://github.com/preservim/nerdtree                    nerdtree

# LSP
clone https://github.com/neovim/nvim-lspconfig                 nvim-lspconfig
clone https://github.com/williamboman/mason.nvim                mason.nvim
clone https://github.com/williamboman/mason-lspconfig.nvim      mason-lspconfig.nvim

# Syntax / highlighting
clone https://github.com/nvim-treesitter/nvim-treesitter        nvim-treesitter

# Completion
clone https://github.com/hrsh7th/nvim-cmp                      nvim-cmp
clone https://github.com/hrsh7th/cmp-nvim-lsp                  cmp-nvim-lsp
clone https://github.com/hrsh7th/cmp-buffer                    cmp-buffer

# Colorscheme
clone https://github.com/lifepillar/vim-solarized8              vim-solarized8

# UI
clone https://github.com/nvim-lualine/lualine.nvim              lualine.nvim

# Editing
clone https://github.com/windwp/nvim-autopairs                  nvim-autopairs

echo ""
echo "Done. Open Neovim and run the following to finish setup:"
echo ""
echo "  :MasonInstall typescript-language-server gopls marksman"
echo "  :TSInstall typescript javascript go markdown markdown_inline lua"
echo ""
echo "Verify LSP is running with :LspInfo after opening a .ts / .go / .md file."
