# Neovim Configuration

Minimal Neovim configuration written entirely in Lua. This repo is symlinked to `~/.config/nvim`.
Philosophy: **every line of config must earn its place — when in doubt, leave it out.**

- Neovim version: 0.12.0
- Package management: Neovim's native `pack/` system (`:help packages`) — no plugin manager
- Language: Lua only — zero Vimscript

---

## CRITICAL RULES

**Rule 1 — No plugin managers.**
Never write `require("lazy")`, `use()` (packer), `vim.call("plug#begin")`, or any plugin manager bootstrap code. If a plugin's README shows lazy.nvim syntax, translate it to a direct `require("plugin-name").setup({})` call. Plugins are installed by git clone into `pack/plugins/start/`.

**Rule 2 — No Vimscript.**
All configuration is Lua. Use Lua equivalents for everything:
- `vim.opt.*` not `vim.cmd("set ...")`
- `vim.api.nvim_create_autocmd()` not `vim.cmd("autocmd ...")`
- `vim.api.nvim_create_augroup()` not `vim.cmd("augroup ...")`
- `vim.keymap.set()` not `vim.cmd("nnoremap ...")`

The only acceptable `vim.cmd()` calls are: `vim.cmd.colorscheme()` and unavoidable one-off ex commands.

**Rule 3 — File separation is strict.**
Each file has one job and one job only:
- `lua/options.lua` — `vim.opt.*` settings. Nothing else.
- `lua/keymaps.lua` — `vim.keymap.set()` calls. Nothing else.
- `lua/plugins.lua` — `packadd` calls and plugin inventory comments. Nothing else.
- `lua/config/*.lua` — Plugin-specific configuration. Never put keybindings here.

Keybindings for a plugin go in `keymaps.lua`, not in that plugin's config file.

**Rule 4 — Plugins are managed by git, not by Lua.**
Adding a plugin means: (1) adding a `git clone` to `scripts/install.sh`, (2) cloning the repo into `pack/plugins/start/` or `pack/plugins/opt/`. Never write Lua that downloads, installs, or bootstraps plugins.

**Rule 5 — No silent bloat.**
Before adding any plugin, ask: is this essential? Reject by default: dashboard/start screens, notification popups (noice.nvim), session managers, project managers, indent guides, git blame decorations, and anything Neovim already provides natively.

---

## Directory Structure

```
nvim_config/                     ← symlinked to ~/.config/nvim
├── init.lua                     # Entry point only — require() calls in order, nothing else
├── lua/
│   ├── options.lua              # All vim.opt.* settings. No keybinds. No plugin calls.
│   ├── keymaps.lua              # ALL vim.keymap.set() calls. Leader key defined here.
│   ├── plugins.lua              # packadd calls for opt/ plugins. Inventory comments.
│   └── config/
│       ├── colorscheme.lua      # Solarized Dark setup
│       ├── nerdtree.lua         # vim.g.NERDTree* variables only (no keybinds)
│       ├── lsp.lua              # nvim-lspconfig setup for ts_ls, gopls, marksman
│       ├── treesitter.lua       # nvim-treesitter parser and highlight config
│       ├── completion.lua       # nvim-cmp setup with LSP and buffer sources
│       └── statusline.lua       # lualine.nvim configuration
├── pack/
│   └── plugins/
│       ├── start/               # Auto-loaded at startup (git cloned, never manually edited)
│       └── opt/                 # Loaded via packadd in lua/plugins.lua
├── scripts/
│   └── install.sh               # Canonical plugin list. Run on fresh system setup.
└── CLAUDE.md
```

`pack/` contents are **never edited directly** — they are managed entirely by `git clone` / `git pull`. Never write files into `pack/`.

---

## Package Management (vim.pack)

Neovim's native package system reads from `pack/{name}/start/` on startup and auto-sources every plugin found there. No Lua code is needed to "load" them — cloning the repo is sufficient.

### start/ vs opt/

| Directory | Behavior | When to use |
|---|---|---|
| `pack/plugins/start/` | Auto-loaded at startup | Almost everything |
| `pack/plugins/opt/` | Must be explicitly loaded with `packadd` | Rarely needed; only when load order matters |

Optional plugins are loaded in `lua/plugins.lua`:
```lua
vim.cmd("packadd vim-solarized8")
```

### Loading order in init.lua

Always require modules in this order:
```lua
require("options")      -- 1. vim options before plugins touch them
require("plugins")      -- 2. packadd calls for opt/ plugins
require("config.colorscheme")  -- 3. colorscheme early to avoid flash
require("keymaps")      -- 4. keybindings after plugins are available
require("config.nerdtree")
require("config.lsp")
require("config.treesitter")
require("config.completion")
require("config.statusline")
```

### Adding a plugin (complete procedure)

1. Add a `git clone --depth=1 <url> pack/plugins/start/<name>` line to `scripts/install.sh`
2. Clone the plugin (or document that the user runs `install.sh`)
3. If placing in `opt/`, add `vim.cmd("packadd <name>")` to `lua/plugins.lua`
4. Create `lua/config/<name>.lua` if configuration is needed
5. Add `require("config.<name>")` to `init.lua` in the correct order
6. Add any keybindings to `lua/keymaps.lua`

### Removing a plugin (complete procedure)

1. Remove its `git clone` line from `scripts/install.sh`
2. Delete the directory: `rm -rf pack/plugins/start/<name>`
3. Remove any `packadd` call from `lua/plugins.lua`
4. Remove `require("config.<name>")` from `init.lua`
5. Remove its keybindings from `lua/keymaps.lua`
6. Delete `lua/config/<name>.lua`

---

## Plugin Inventory

All plugins live in `pack/plugins/start/` (auto-loaded) unless marked as `opt/`.

| Directory name | Git URL | Purpose |
|---|---|---|
| `nerdtree` | `https://github.com/preservim/nerdtree` | File tree |
| `nvim-lspconfig` | `https://github.com/neovim/nvim-lspconfig` | LSP client configuration |
| `mason.nvim` | `https://github.com/williamboman/mason.nvim` | LSP/tool installer |
| `mason-lspconfig.nvim` | `https://github.com/williamboman/mason-lspconfig.nvim` | Bridges mason + lspconfig |
| `nvim-treesitter` | `https://github.com/nvim-treesitter/nvim-treesitter` | Syntax highlighting |
| `nvim-cmp` | `https://github.com/hrsh7th/nvim-cmp` | Completion engine |
| `cmp-nvim-lsp` | `https://github.com/hrsh7th/cmp-nvim-lsp` | LSP completion source |
| `cmp-buffer` | `https://github.com/hrsh7th/cmp-buffer` | Buffer word completion source |
| `vim-solarized8` | `https://github.com/lifepillar/vim-solarized8` | Solarized Dark colorscheme |
| `lualine.nvim` | `https://github.com/nvim-lualine/lualine.nvim` | Status line |
| `nvim-autopairs` | `https://github.com/windwp/nvim-autopairs` | Auto-close brackets/parens |

---

## LSP Configuration

LSP config lives in `lua/config/lsp.lua`. Three servers are configured:

### TypeScript
- **lspconfig name**: `ts_ls` (NOT `tsserver` — that name was deprecated in nvim-lspconfig)
- **Mason package**: `typescript-language-server`
- **Requires**: `typescript-language-server` and `typescript` installed via npm
- **Post-install**: `:MasonInstall typescript-language-server`

### Go
- **lspconfig name**: `gopls`
- **Mason package**: `gopls`
- **Requires**: Go installed, `gopls` available in PATH
- **Post-install**: `:MasonInstall gopls`

### Markdown
- **lspconfig name**: `marksman`
- **Mason package**: `marksman`
- **Post-install**: `:MasonInstall marksman`

### LSP setup pattern in lsp.lua

**Do NOT use `require('lspconfig').server.setup({})`** — that API is deprecated in Neovim 0.11+ and will be removed in nvim-lspconfig v3.0.0. Use `vim.lsp.config` and `vim.lsp.enable` instead.

nvim-lspconfig ships server definitions as files in its `lsp/` directory (e.g. `lsp/ts_ls.lua`, `lsp/gopls.lua`). Neovim reads these automatically from the runtimepath when `vim.lsp.enable()` is called.

```lua
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Apply capabilities to all servers at once using the '*' wildcard
vim.lsp.config("*", { capabilities = capabilities })

-- Enable servers (reads their config from nvim-lspconfig's lsp/ directory)
vim.lsp.enable("ts_ls")
vim.lsp.enable("marksman")

-- Override specific settings before enabling
vim.lsp.config("gopls", { settings = { gopls = { staticcheck = true } } })
vim.lsp.enable("gopls")
```

Always use `vim.lsp.config("*", { capabilities = ... })` to apply capabilities globally rather than per-server. Define capabilities once at the top of `lsp.lua`.

### Diagnostics

Configure diagnostics signs once in `lsp.lua`:
```lua
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
})
```

---

## Colorscheme

Solarized Dark via `lifepillar/vim-solarized8`. Config in `lua/config/colorscheme.lua`:

```lua
vim.opt.termguicolors = true  -- Required for true-color Solarized
vim.opt.background = "dark"
vim.cmd.colorscheme("solarized8")
```

**Important**: `vim.opt.termguicolors = true` must be set before `colorscheme` is applied, and your terminal must support true color (24-bit). If colors look wrong, verify your terminal's `$TERM` and true-color support.

`vim.cmd.colorscheme("solarized8")` is the Lua-idiomatic form (function call style). Not `vim.cmd("colorscheme solarized8")`.

The colorscheme require is loaded early in `init.lua` (after options, before keymaps) to prevent a color flash on startup.

---

## Treesitter Parsers

nvim-treesitter was rewritten in 2024. The old `nvim-treesitter.configs` module **no longer exists**. The plugin now solely manages parser installation. Treesitter highlighting is enabled via `vim.treesitter.start()`.

Config in `lua/config/treesitter.lua`:
```lua
require("nvim-treesitter").setup()

local group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "typescript", "typescriptreact", "javascript", "go", "markdown", "lua" },
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
```

**Never write** `require("nvim-treesitter.configs").setup(...)` — that module does not exist in the current version.

Parsers are compiled binaries stored in `stdpath('data')/site/parser/` (outside this repo, nothing to gitignore here).

After fresh install, run in Neovim: `:TSInstall typescript javascript go markdown markdown_inline lua`

Do not use `ensure_installed` — install parsers manually with `:TSInstall`.

---

## Lua Patterns

### vim.opt for options
```lua
-- Always vim.opt — never vim.o, never vim.cmd("set ...")
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
```

### vim.g for plugin globals (NERDTree, colorschemes)
```lua
-- NERDTree is a Vimscript plugin configured via g: variables
vim.g.NERDTreeShowHidden = 1
vim.g.NERDTreeMinimalUI = 1
vim.g.NERDTreeIgnore = { "node_modules", ".git" }
```

### Keymaps — always with noremap, silent, desc
```lua
-- In keymaps.lua — this is the ONLY place keybindings are defined
vim.g.mapleader = " "  -- Leader key defined at top of keymaps.lua

vim.keymap.set("n", "<leader>e", ":NERDTreeToggle<CR>",
  { noremap = true, silent = true, desc = "Toggle file tree" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition,
  { noremap = true, silent = true, desc = "Go to definition" })
```

Always include: `noremap = true`, `silent = true`, `desc = "..."`. Mode as string: `"n"`, `"i"`, `"v"`, `"x"`, `"t"`.

### Autocommands — always use named augroups
```lua
local group = vim.api.nvim_create_augroup("GoFormat", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
```

Always `{ clear = true }` on augroup to prevent duplicate autocommands when config is reloaded.

### require() without pcall
```lua
-- In init.lua — fail loudly so errors are visible
require("options")
require("plugins")
require("config.colorscheme")
require("keymaps")
require("config.nerdtree")
require("config.lsp")
require("config.treesitter")
require("config.completion")
require("config.statusline")
```

Do not wrap in `pcall`. A broken module should surface an error, not silently continue with a broken config.

---

## init.lua Constraints

`init.lua` is the entry point only. It must contain nothing but `require()` calls in the correct order. Hard limits:
- No `vim.opt.*` — that belongs in `options.lua`
- No `vim.keymap.set()` — that belongs in `keymaps.lua`
- No inline plugin configuration
- No more than ~15 lines total

If asked to "add X to init.lua", the right answer is almost always: add it to the appropriate module file and add/reorder the `require()` call if needed.

---

## scripts/install.sh Contract

This file is the **canonical plugin manifest**. It must:
- Have one `git clone --depth=1 <url> pack/plugins/start/<name>` per plugin
- Be idempotent: check with `[ -d ... ] || git clone ...` before cloning
- Include the post-install steps as comments at the bottom

Template entry:
```bash
[ -d pack/plugins/start/nerdtree ] || \
  git clone --depth=1 https://github.com/preservim/nerdtree pack/plugins/start/nerdtree
```

Post-install comment block:
```bash
# After running this script, open Neovim and run:
# :MasonInstall typescript-language-server gopls marksman
# :TSInstall typescript javascript go markdown markdown_inline lua
```

`--depth=1` (shallow clone) is preferred — reduces disk usage and clone time.

---

## Adding New Language Support

Template procedure when adding a new LSP language:

1. Find the lspconfig server name at: `https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md`
2. Find the Mason package name (often different from the lspconfig name — always verify)
3. Add to `lua/config/lsp.lua`:
   ```lua
   lspconfig.<server_name>.setup({ capabilities = capabilities })
   ```
4. Add to the post-install notes in `scripts/install.sh`:
   ```bash
   # :MasonInstall <mason-package-name>
   ```
5. If a treesitter parser exists: add to the post-install notes: `# :TSInstall <language>`
6. Verify with `:LspInfo` after opening a file of the target type

---

## What Claude Should NEVER Do

- Add a plugin manager (lazy.nvim, packer.nvim, rocks.nvim, vim-plug, or any other)
- Write Vimscript (`.vim` files, `vim.cmd("set ...")`, `vim.cmd("autocmd ...")`, `vim.cmd("augroup ...")`)
- Put keybindings inside `lua/config/*.lua` files
- Put `vim.opt` settings anywhere other than `lua/options.lua`
- Add a plugin without updating `scripts/install.sh`
- Write files into the `pack/` directory
- Use `vim.o` instead of `vim.opt` (inconsistent for list-type options)
- Use the deprecated lspconfig server name `tsserver` — it is now `ts_ls`
- Wrap `require()` calls in `pcall` in `init.lua` — fail loudly
- Use `vim.api.nvim_set_keymap` — always use `vim.keymap.set`
- Add plugins for things Neovim provides natively (built-in terminal, `:grep`, `vim.ui.select`)
- Use `require('lspconfig').server.setup({})` — use `vim.lsp.config` + `vim.lsp.enable` instead
- Use `require('nvim-treesitter.configs').setup({})` — that module no longer exists; use the FileType autocmd + `vim.treesitter.start()` pattern
- Define `vim.g.mapleader` anywhere other than the top of `lua/keymaps.lua`
