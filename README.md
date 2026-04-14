# Neovim Configuration

Minimal Neovim config written entirely in Lua. No plugin manager — uses Neovim's native `pack/` system.

## Prerequisites

- macOS
- Git
- A terminal with true color (24-bit) support (iTerm2, Kitty, Alacritty, WezTerm, Ghostty, etc.)

## Install Neovim

```bash
brew install neovim
```

Requires version **0.12.0** or later. Verify with:

```bash
nvim --version
```

## Install Node.js and Go (for LSP servers)

```bash
brew install node go
```

## Set Up the Config

Clone this repo and symlink it to Neovim's config directory:

```bash
git clone https://github.com/splittingfield/nvim_config.git ~/code/nvim_config
ln -sf ~/code/nvim_config ~/.config/nvim
```

## Install Plugins

From the repo root:

```bash
cd ~/code/nvim_config
bash scripts/install.sh
```

This clones all plugins into `pack/plugins/start/` using shallow git clones.

## Finish Setup in Neovim

Open Neovim and run these commands:

```vim
:MasonInstall typescript-language-server gopls marksman
:TSInstall typescript javascript go markdown markdown_inline lua
```

Verify LSP is working by opening a `.ts`, `.go`, or `.md` file and running `:LspInfo`.

## Updating Plugins

Pull the latest version of any plugin:

```bash
cd pack/plugins/start/<plugin-name>
git pull
```

## What's Included

| Plugin | Purpose |
|---|---|
| nerdtree | File tree |
| nvim-lspconfig | LSP client configuration |
| mason.nvim + mason-lspconfig.nvim | LSP server installer |
| nvim-treesitter | Syntax highlighting |
| nvim-cmp + cmp-nvim-lsp + cmp-buffer | Autocompletion |
| vim-solarized8 | Solarized Dark colorscheme |
| lualine.nvim | Status line |
| nvim-autopairs | Auto-close brackets/parens |
| snacks.nvim | Fuzzy finder + utilities |
| render-markdown.nvim | Markdown rendering |

## LSP Servers

| Language | Server |
|---|---|
| TypeScript/JavaScript | typescript-language-server |
| Go | gopls |
| Markdown | marksman |
