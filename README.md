# MrClaro Neovim Setup

A modern, modular and productivity-focused Neovim configuration built around **Lazy.nvim**, with strong native support for **Rust**, **Go**, **Python**, **PHP**, **Java**, **TypeScript/JavaScript/Angular**, **Docker**, **SQL**, **Flutter/Dart**, **Git workflows**, **debugging**, **AI-assisted development**, and a clean terminal-first editing experience.

This setup is designed for developers who want a fast, keyboard-driven IDE inside Neovim without losing the simplicity and composability of the editor.

---

## Highlights

- Modular plugin architecture organized by domain
- Native Neovim 0.11/0.12 LSP setup (`vim.lsp.config` + `mason-lspconfig` v2 + `mason-tool-installer`)
- Rust-first workflow with `rustaceanvim`, `rust-analyzer`, `clippy`, `rustfmt`, and `codelldb`
- Full Debug Adapter Protocol setup for Rust, JavaScript/TypeScript, Python, Go, PHP, Lua, and Flutter/Dart
- Integrated testing with `neotest` and async task runner with `overseer.nvim`
- AI-assisted development with Antigravity (`antigravity.nvim`), Avante, OpenCode, and Copilot via `blink.cmp`
- Modern completion powered by `blink.cmp` with custom Angular Control Flow snippets
- Treesitter-based syntax, indentation, context, and textobjects (`mini.ai`)
- Git workflow with `snacks.lazygit`, `gitsigns`, `diffview`, `git-conflict`, and `advanced-git-search`
- Telescope fuzzy finding + `snacks.picker` (projects & `vim.ui.select`)
- Oil-based file explorer
- Formatting with `conform.nvim` and async linting with `nvim-lint`
- Inline diagnostics (`tiny-inline-diagnostic`), Trouble, Todo comments, sessions, and project navigation
- Polished UI with Noirbuddy, Snacks, Noice, Fidget, Lualine, Bufferline, Incline, and WhichKey

---

## Philosophy

This configuration is built around a simple idea:

> Neovim should be fast, modular, beautiful, and powerful enough to replace a full IDE while still feeling like Neovim.

The setup is organized by responsibility. Plugin specs live inside `lua/plugins`, while reusable internal modules live inside `lua/core`, and global editor configuration lives inside `lua/config`.

---

## Directory Structure

```text
lua/
  config/
    options.lua
    keymaps.lua
    autocmds.lua
    filetypes.lua
    diagnostics.lua
    lsp-keymaps.lua
    lazy.lua

  core/
    debug/
      init.lua
      keymaps.lua
      mason.lua
      signs.lua
      ui.lua
      adapters/
        js.lua
        rust.lua
        python.lua
        go.lua
        lua.lua
        php.lua

    lsp/
      servers.lua

  plugins/
    ai/
    colors/
    completion/
    debug/
    editor/
    git/
    lang/
    lsp/
    navigation/
    productivity/
    search/
    tools/
    treesitter/
    ui/
    utility/

snippets/
  package.json
  angular-html.json
```

---

## Requirements

### Core

- Neovim 0.11+ (tested on 0.12)
- Git
- Make
- Ripgrep
- fd
- Node.js
- npm
- A Nerd Font
- LazyGit
- lsof (for `opencode.nvim`)

### Recommended on Arch Linux

```bash
sudo pacman -S --needed \
  neovim git base-devel ripgrep fd fzf \
  nodejs npm rustup lldb clang \
  luarocks lazygit lsof
```

### Rust Toolchain

This setup expects Rust to be managed by `rustup`, not Mason.

```bash
rustup default stable
rustup component add rust-analyzer rust-src clippy rustfmt
```

Verify:

```bash
which rust-analyzer
rust-analyzer --version
cargo clippy --version
```

Expected:

```text
~/.cargo/bin/rust-analyzer
```

---

## Installation

Back up your existing Neovim configuration:

```bash
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

Clone the repository:

```bash
git clone https://github.com/MrClaro/nvim ~/.config/nvim
```

Start Neovim:

```bash
nvim
```

Sync plugins:

```vim
:Lazy sync
```

Install external tools:

```vim
:Mason
```

---

## Plugin Categories

### AI

- `antigravity.nvim` (`agy` TUI multi-session tabs, `@` context mentions, native diff review, and MCP IDE bridge)
- `avante.nvim`
- `opencode.nvim`

Used for AI-assisted coding, refactoring, reviewing, and interacting with the current buffer or selected ranges.

### Completion

- `blink.cmp`
- `friendly-snippets`
- `copilot.lua` (feeding `blink-cmp-copilot`, without duplicate ghost text)
- `blink-cmp-copilot`
- `blink-cmp-env`
- `lazydev.nvim`
- Custom VSCode-format snippets in `snippets/` (Angular 17+ Control Flow)

Completion is powered by `blink.cmp`, with LSP, snippets, path, buffer, environment variables, LazyDev, Copilot, and `nvim-highlight-colors` swatches.

### Rust

- `rustaceanvim`
- `crates.nvim`
- `rust-analyzer`
- `clippy`
- `rustfmt`
- `codelldb`

Rust is intentionally separated from Mason's LSP installation flow. The Rust toolchain is managed by `rustup`, while Neovim integrates with it through `rustaceanvim`.

### Debug

- `nvim-dap`
- `nvim-dap-ui`
- `mason-nvim-dap`
- `nvim-dap-python`
- `nvim-dap-go`
- `one-small-step-for-vimkind`
- `js-debug-adapter` (native `nvim-dap` server adapter)
- `codelldb`

DAP adapters are modularized by language under `lua/core/debug/adapters`.

### LSP

- `nvim-lspconfig` (native `vim.lsp.config` / `vim.lsp.enable`)
- `mason.nvim`
- `mason-lspconfig.nvim`
- `mason-tool-installer.nvim`
- `schemastore.nvim`
- `fidget.nvim`

Generic LSP servers are configured separately from language-specific plugins like Rust, Java, and TypeScript.

### Treesitter

- `nvim-treesitter`
- `nvim-treesitter-context`
- `nvim-treesitter-textobjects` (wired into `mini.ai`)

Used for syntax highlighting, indentation, code context, and structural textobjects (`af`/`if`, `ac`/`ic`, `ao`/`io`).

### Git

- `snacks.nvim` (`Snacks.lazygit`)
- `gitsigns.nvim`
- `diffview.nvim`
- `git-conflict.nvim`
- `advanced-git-search.nvim`
- `vim-fugitive`
- `vim-rhubarb`

### Search

- `telescope.nvim`
- `telescope-fzf-native.nvim`
- `snacks.nvim` (`Snacks.picker.projects`)

### Editor

- `oil.nvim`
- `mini.nvim` (`ai`, `surround`, `move`, `bracketed`)
- `conform.nvim`
- `nvim-lint`
- `ts-comments.nvim`
- `nvim-highlight-colors`
- `ccc.nvim`
- `nvim-ufo`
- `hlchunk.nvim`
- `hardtime.nvim`
- `suda.vim`

### UI

- `noirbuddy` + custom `lua/config/highlights.lua`
- `snacks.nvim` (`bigfile`, `quickfile`, `bufdelete`, `input`, `picker`, `notifier`, `words`, `lazygit`, `zen`)
- `noice.nvim`
- `fidget.nvim`
- `tiny-inline-diagnostic.nvim`
- `alpha-nvim`
- `bufferline.nvim`
- `lualine.nvim`
- `incline.nvim`
- `trouble.nvim`
- `which-key.nvim`

### Productivity & Testing

- `neotest` (`neotest-vitest`, `neotest-jest`, `neotest-python`, `neotest-golang`, `neotest-phpunit`, `rustaceanvim.neotest`)
- `overseer.nvim`
- `neogen`
- `refactoring.nvim`
- `dial.nvim`
- `todo-comments.nvim`
- `persisted.nvim`
- `markdown-preview.nvim`
- `render-markdown.nvim`
- `mdx.nvim`

### Web / API Tools

- `kulala.nvim`
- `live-server.nvim`
- `cloak.nvim`
- `nvim-ts-autotag`

---

## Language Support

### Rust

Rust is one of the main focuses of this setup.

Features:

- `rust-analyzer` via `rustup`
- `clippy` on check
- `rustfmt` formatting
- `rustaceanvim` commands
- macro expansion
- error explanation
- runnable/testable/debuggable discovery
- DAP through `codelldb`
- Treesitter and LSP semantic highlighting

Useful commands:

```vim
:RustLsp runnables
:RustLsp testables
:RustLsp debuggables
:RustLsp explainError
:RustLsp renderDiagnostic
:RustLsp expandMacro
```

### Java

Java support is powered by `nvim-java` and JDTLS.

Features:

- Automatic compatible JDK (21–25) detection from `/usr/lib/jvm/` even when `mise` exposes a newer default JDK
- JDTLS integration
- Java test support
- Java DAP support
- code actions
- extract method through LSP code actions when supported by JDTLS

### TypeScript / JavaScript / Angular

TypeScript support is handled through `typescript-tools.nvim`, while Angular has its own LSP configuration (`workspace_required = true`, attached only inside Angular workspaces), `htmlangular` filetype detection, `angular` Treesitter parser, and Angular 17+ Control Flow snippets (`@for`, `@if`, `@switch`, `@defer`, `@let`).

Features:

- TS/JS LSP
- inlay hints
- code actions
- DAP via `js-debug-adapter`
- browser debugging
- Node debugging
- Jest debugging

### Flutter / Dart

Flutter support is powered by `flutter-tools.nvim`.

Features:

- Flutter run
- hot reload
- hot restart
- devices
- emulators
- outline
- DevTools
- DAP integration

### Python

- `pyright` (type checking, hover, navigation) + `ruff` LSP (fast linting and code actions)
- Formatting via `ruff_organize_imports` and `ruff_format`
- Debugging via `debugpy` (`nvim-dap-python`)
- Testing via `neotest-python`

### Go

- `gopls` with `gofumpt`, `staticcheck`, analyses, codelenses, and inlay hints
- Formatting via `goimports` + `gofumpt`
- Linting via `golangci-lint`
- Debugging via `delve` (`nvim-dap-go`)
- Testing via `neotest-golang`

### PHP

- `intelephense` LSP (runs via Node.js, no PHP runtime required for LSP features)
- Formatting via `pint` / `php-cs-fixer` (with LSP fallback when PHP CLI is unavailable)
- Linting via `phpstan` and `phpcs` (when project `phpcs.xml*` is present)
- Debugging via `php-debug-adapter` (Xdebug)
- Testing via `neotest-phpunit`

### Docker

- `dockerls` for `Dockerfile` and `docker_compose_language_service` for `docker-compose*.y(a)ml` / `compose*.y(a)ml` (`yaml.docker-compose` filetype)
- Linting via `hadolint`
- Formatting for Docker Compose YAML via `prettierd` / `prettier`

### SQL

- `sqls` LSP (`sql`, `mysql`)
- Formatting via `sql-formatter`
- Linting via `sqlfluff` (automatically falls back to `--dialect=ansi` when no `.sqlfluff` config exists)

---

## Keymaps

Leader key:

```text
Space
```

The following list focuses on custom and plugin-specific mappings, excluding most default Neovim mappings.

---

## General Editing

| Key          | Action                     |
| ------------ | -------------------------- |
| `<C-s>`      | Save file                  |
| `<leader>sn` | Save without formatting    |
| `<leader>cS` | Source current file        |
| `<leader>vw` | Toggle line wrap           |
| `<leader>x`  | `chmod +x` current file    |
| `<leader>va` | Select all                 |
| `<leader>rw` | Replace word under cursor  |
| `=ap`        | Reindent paragraph         |
| `+` / `-`    | Increment/decrement (`dial`) |
| `<M-o>`      | Add blank line below       |
| `<M-O>`      | Add blank line above       |

---

## Clipboard / Register Helpers

System clipboard is enabled globally (`clipboard = "unnamedplus"`).

| Key         | Action                          |
| ----------- | ------------------------------- |
| `<leader>p` | Paste from yank register        |
| `<leader>P` | Paste before from yank register |
| `<leader>D` | Delete line without yanking     |
| `<leader>C` | Change line without yanking     |

---

## Window and Buffer Navigation

| Key          | Action                     |
| ------------ | -------------------------- |
| `<Tab>`      | Next buffer                |
| `<S-Tab>`    | Previous buffer            |
| `<leader>bd` | Close buffer               |
| `<leader>bn` | New buffer                 |
| `<leader>bh` | Close buffers to the left  |
| `<leader>bl` | Close buffers to the right |
| `<leader>bo` | Close all other buffers    |
| `<leader>q`  | Close buffer               |
| `ss`         | Horizontal split           |
| `sv`         | Vertical split             |
| `<leader>wh` | Move to left window        |
| `<leader>wj` | Move to lower window       |
| `<leader>wk` | Move to upper window       |
| `<leader>wl` | Move to right window       |
| `<Up>`       | Resize window up           |
| `<Down>`     | Resize window down         |
| `<Left>`     | Resize window left         |
| `<Right>`    | Resize window right        |

---

## Telescope / Search

| Key                | Action                 |
| ------------------ | ---------------------- |
| `<leader><leader>` | Find files             |
| `<leader>ff`       | Find files             |
| `<leader>fr`       | Recent files           |
| `<leader>fg`       | Git files              |
| `<leader>/`        | Live grep              |
| `<leader>fw`       | Grep word under cursor |
| `<leader>fb`       | Open buffers           |
| `<leader>fd`       | Diagnostics            |
| `<leader>fD`       | LSP definitions        |
| `<leader>fi`       | LSP implementations    |
| `<leader>ft`       | LSP type definitions   |
| `<leader>fs`       | Document symbols       |
| `<leader>fS`       | Workspace symbols      |
| `<leader>fh`       | Help tags              |
| `<leader>fk`       | Keymaps                |
| `<leader>fc`       | Commands               |
| `<leader>f:`       | Command history        |
| `<leader>fp`       | Find projects          |

---

## LSP

| Key          | Action                         |
| ------------ | ------------------------------ |
| `gd`         | Go to definition               |
| `gD`         | Go to declaration              |
| `gi`         | Go to implementation           |
| `gr`         | References                     |
| `gt`         | Go to type definition          |
| `K`          | Hover docs                     |
| `<leader>k`  | Signature help                 |
| `<leader>rn` | Rename symbol                  |
| `<leader>ca` | Code action                    |
| `<leader>co` | Organize imports               |
| `gl`         | Diagnostic float               |
| `<C-j>`      | Next diagnostic                |
| `<C-k>`      | Previous diagnostic            |
| `<leader>cR` | Restart LSP (`:lsp restart`)   |
| `<leader>vv` | Toggle inline diagnostics      |
| `<leader>vi` | Toggle inlay hints             |

---

## Rust

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>Rr` | Rust runnables         |
| `<leader>Rt` | Rust testables         |
| `<leader>Rd` | Rust debuggables       |
| `<leader>Re` | Explain Rust error     |
| `<leader>RD` | Render Rust diagnostic |
| `<leader>Rm` | Expand Rust macro      |

---

## Debugging

| Key           | Action                 |
| ------------- | ---------------------- |
| `<leader>dc`  | Continue               |
| `<leader>dso` | Step over              |
| `<leader>dsi` | Step into              |
| `<leader>dsu` | Step out               |
| `<leader>db`  | Toggle breakpoint      |
| `<leader>dB`  | Conditional breakpoint |
| `<leader>dl`  | Log point              |
| `<leader>du`  | Toggle DAP UI          |
| `<leader>de`  | Eval expression        |
| `<leader>dr`  | Open REPL              |
| `<leader>dq`  | Terminate              |
| `<leader>dC`  | Clear all breakpoints  |

---

## Git

| Key           | Action                      |
| ------------- | --------------------------- |
| `<leader>lg`  | LazyGit (`Snacks.lazygit`)  |
| `<leader>lf`  | LazyGit log                 |
| `<leader>lF`  | LazyGit log current file    |
| `<leader>ga`  | Advanced Git Search         |
| `<leader>gdo` | Diffview open               |
| `<leader>gdc` | Diffview close              |
| `<leader>gdh` | File history                |
| `<leader>gdH` | Branch history              |
| `<leader>gb`  | Git blame line              |
| `<leader>gB`  | Toggle blame                |
| `<leader>gD`  | Git diff this               |
| `<leader>gp`  | Preview hunk                |
| `<leader>gr`  | Reset hunk                  |
| `<leader>gR`  | Reset buffer                |
| `<leader>gs`  | Stage hunk                  |
| `<leader>gS`  | Stage buffer                |
| `<leader>gu`  | Undo stage hunk             |
| `]h`          | Next hunk                   |
| `[h`          | Previous hunk               |

---

## Harpoon

| Key          | Action                |
| ------------ | --------------------- |
| `<leader>ha` | Add file              |
| `<leader>hh` | Toggle Harpoon menu   |
| `<leader>hn` | Next Harpoon file     |
| `<leader>hp` | Previous Harpoon file |
| `<leader>1`  | Harpoon file 1        |
| `<leader>2`  | Harpoon file 2        |
| `<leader>3`  | Harpoon file 3        |
| `<leader>4`  | Harpoon file 4        |
| `<leader>5`  | Harpoon file 5        |

---

## Oil File Explorer

| Key         | Action                         |
| ----------- | ------------------------------ |
| `<leader>e` | Open parent directory          |
| `<leader>E` | Open current working directory |

Inside Oil:

| Key           | Action                   |
| ------------- | ------------------------ |
| `<CR>` / `l`  | Open/select              |
| `h` / `-`     | Parent directory         |
| `.`           | Toggle hidden files      |
| `<C-p>`       | Preview                  |
| `<C-s>`       | Open in horizontal split |
| `<C-v>`       | Open in vertical split   |
| `<C-t>`       | Open in tab              |
| `q` / `<C-c>` | Close                    |

---

## AI

### Antigravity (`agy` TUI)

| Key          | Mode       | Action                                 |
| ------------ | ---------- | -------------------------------------- |
| `<M-a>`      | Normal/Term | Toggle Antigravity terminal           |
| `<leader>At` | Normal     | Toggle Antigravity terminal            |
| `<leader>Af` | Normal     | Focus / hide Antigravity               |
| `<leader>Ac` | Normal     | Continue last conversation             |
| `<leader>Ar` | Normal     | Resume conversation                    |
| `<leader>Am` | Normal     | Select model (new session)             |
| `<leader>An` | Normal     | New session tab                        |
| `<leader>Al` | Normal     | List / switch sessions                 |
| `<leader>Ab` | Normal     | Add current buffer to context          |
| `<leader>As` | Visual     | Send selection as `@` mention          |
| `<leader>As` | Oil/Picker | Add file from explorer                 |
| `<leader>Aa` | Normal     | Accept proposed diff                   |
| `<leader>Ad` | Normal     | Deny proposed diff                     |
| `<leader>Ax` | Normal     | Close all sessions                     |

Inside the Antigravity terminal (Normal mode): `H` / `L` or `[b` / `]b` switches session tabs. Run `:AntigravityMcpInstall` once to expose Neovim buffers, diagnostics, selection tracking, and native diffs to `agy` via MCP.

### Avante

| Key          | Action               |
| ------------ | -------------------- |
| `<leader>aa` | Ask                  |
| `<leader>an` | New ask              |
| `<leader>ae` | Edit selected code   |
| `<leader>az` | Toggle Zen Mode      |
| `<leader>at` | Toggle Avante        |
| `<leader>af` | Focus Avante         |
| `<leader>ar` | Refresh              |
| `<leader>aS` | Stop                 |
| `<leader>as` | Toggle suggestion    |
| `<leader>aR` | Display repo map     |
| `<leader>a?` | Select model         |
| `<leader>ah` | Select history       |
| `<leader>aB` | Add all open buffers |

### OpenCode

| Key          | Action                    |
| ------------ | ------------------------- |
| `<leader>oa` | Ask about current context |
| `<leader>oA` | Ask                       |
| `<leader>os` | Select action             |
| `<leader>ot` | Toggle OpenCode           |
| `<leader>oo` | Add range                 |
| `<leader>ol` | Add line                  |
| `<leader>ou` | Scroll up                 |
| `<leader>od` | Scroll down               |

---

## Refactoring

| Key          | Mode          | Action                   |
| ------------ | ------------- | ------------------------ |
| `<leader>re` | Visual        | Extract function         |
| `<leader>rf` | Visual        | Extract function to file |
| `<leader>rv` | Visual        | Extract variable         |
| `<leader>ri` | Normal/Visual | Inline variable          |
| `<leader>rI` | Normal        | Inline function          |
| `<leader>rb` | Normal        | Extract block            |
| `<leader>rB` | Normal        | Extract block to file    |

---

## Productivity

| Key          | Action                    |
| ------------ | ------------------------- |
| `<leader>cn` | Generate docstring        |
| `<leader>cf` | Format buffer             |
| `<leader>cp` | Color picker              |
| `<leader>cc` | Convert color             |
| `<leader>uu` | Toggle Undotree           |
| `<leader>ua` | Open Alpha dashboard      |
| `<leader>ut` | Toggle Treesitter context |
| `<leader>uH` | Toggle Hardtime           |
| `<leader>un` | Notification history      |
| `<leader>uN` | Dismiss notifications     |
| `<leader>z`  | Toggle Zen Mode           |
| `<leader>mp` | Markdown preview          |
| `<leader>ss` | Save session              |
| `<leader>sl` | Load session              |
| `<leader>sd` | Delete session            |
| `<leader>sr` | Search and replace        |
| `<leader>sw` | Search current word       |
| `<leader>td` | Todo Trouble              |
| `<leader>tf` | Todo Telescope            |

---

## Testing (`neotest`) & Tasks (`overseer`)

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>Tt` | Run nearest test       |
| `<leader>Tf` | Run test file          |
| `<leader>Ta` | Run all tests          |
| `<leader>Td` | Debug nearest test     |
| `<leader>Ts` | Toggle test summary    |
| `<leader>To` | Show test output       |
| `<leader>TO` | Toggle output panel    |
| `<leader>Tw` | Watch test file        |
| `<leader>TS` | Stop test run          |
| `<leader>Or` | Overseer: Run task     |
| `<leader>Ot` | Overseer: Toggle list  |
| `<leader>Oa` | Overseer: Task action  |
| `<leader>Ob` | Overseer: Build task   |

---

## HTTP / REST

Powered by `kulala.nvim`.

| Key          | Action           |
| ------------ | ---------------- |
| `<leader>Hr` | Run request      |
| `<leader>Ha` | Run all requests |
| `<leader>Hp` | Previous request |
| `<leader>Hn` | Next request     |
| `<leader>Hc` | Copy as cURL     |
| `<leader>Hi` | Inspect request  |

---

## Flutter

| Key          | Action       |
| ------------ | ------------ |
| `<leader>Fr` | Flutter run  |
| `<leader>Fq` | Flutter quit |
| `<leader>FR` | Hot reload   |
| `<leader>FS` | Hot restart  |
| `<leader>Fd` | Devices      |
| `<leader>Fe` | Emulators    |
| `<leader>Fo` | Outline      |
| `<leader>Fl` | DevTools     |
| `<leader>Fc` | Clear log    |

---

## Trouble

| Key          | Action                     |
| ------------ | -------------------------- |
| `<leader>tx` | Diagnostics                |
| `<leader>tX` | Buffer diagnostics         |
| `<leader>ts` | Symbols                    |
| `<leader>tl` | LSP references/definitions |
| `<leader>tL` | Location list              |
| `<leader>tQ` | Quickfix list              |

---

## Sudo Editing

Powered by `suda.vim`.

| Key          | Action        |
| ------------ | ------------- |
| `<leader>uw` | Write as sudo |
| `<leader>ur` | Read as sudo  |

---

## Live Server

| Key          | Action            |
| ------------ | ----------------- |
| `<leader>Ls` | Start Live Server |
| `<leader>Lq` | Stop Live Server  |

---

## Flash Navigation

| Key  | Action            |
| ---- | ----------------- |
| `zk` | Flash jump        |
| `Zk` | Flash Treesitter  |
| `Zr` | Remote flash      |
| `ZR` | Treesitter search |

---

## Treesitter and Movement

| Key         | Action                        |
| ----------- | ----------------------------- |
| `[n` / `]n` | Previous/next Treesitter item |
| `[d` / `]d` | Previous/next diagnostic      |
| `[b` / `]b` | Previous/next buffer          |
| `[c` / `]c` | Previous/next comment         |
| `[x` / `]x` | Previous/next conflict        |
| `[i` / `]i` | Previous/next indent          |
| `[u` / `]u` | Previous/next undo state      |
| `<M-h>`     | Move line/selection left      |
| `<M-j>`     | Move line/selection down      |
| `<M-k>`     | Move line/selection up        |
| `<M-l>`     | Move line/selection right     |

---

## Folding

Powered by `nvim-ufo`.

| Key  | Action          |
| ---- | --------------- |
| `zR` | Open all folds  |
| `zM` | Close all folds |

---

## Formatting

Formatting is handled by `conform.nvim`.

Configured formatters include:

| Filetype                         | Formatter                                 |
| -------------------------------- | ----------------------------------------- |
| JavaScript / TypeScript          | `prettierd`, `prettier`                   |
| React / TSX / JSX                | `prettierd`, `prettier`                   |
| HTML / Angular / CSS / SCSS      | `prettierd`, `prettier`                   |
| JSON / YAML / Docker Compose / MD | `prettierd`, `prettier`                  |
| Lua                              | `stylua`                                  |
| Shell                            | `shfmt`                                   |
| Fish                             | `fish_indent`                             |
| Go                               | `goimports`, `gofumpt`                    |
| Python                           | `ruff_organize_imports`, `ruff_format`    |
| PHP                              | `pint`, `php_cs_fixer` (LSP fallback)     |
| Rust                             | `rustfmt`                                 |
| SQL                              | `sql_formatter`                           |
| TOML                             | `tombi`                                   |
| Java                             | LSP formatting                            |
| Kotlin                           | LSP formatting                            |
| Dart                             | `dart_format`                             |

Manual format:

```vim
<leader>cf
```

---

## Debug Adapter Support

| Language                | Adapter                       |
| ----------------------- | ----------------------------- |
| Rust / C / C++          | `codelldb`                    |
| JavaScript / TypeScript | `js-debug-adapter`            |
| Python                  | `debugpy`                     |
| Go                      | `delve` through `nvim-dap-go` |
| PHP                     | `php-debug-adapter`           |
| Lua                     | `nlua` attach                 |
| Dart / Flutter          | Dart / Flutter debug adapter  |

---

## LSP Servers

Generic LSP servers are configured under `lua/core/lsp/servers.lua`.

Configured servers include:

- Angular (`angularls`)
- Bash (`bashls`)
- CSS (`cssls`)
- Docker (`dockerls`)
- Docker Compose (`docker_compose_language_service`)
- Go (`gopls`)
- HTML (`html`)
- JSON (`jsonls` + SchemaStore)
- Kotlin (`kotlin_language_server`)
- Lua (`lua_ls`)
- Markdown (`marksman`)
- PHP (`intelephense`)
- Python (`pyright` + `ruff`)
- SQL (`sqls`)
- TailwindCSS (`tailwindcss`)
- TOML (`tombi`)
- YAML (`yamlls` + SchemaStore)

Rust, Java, and TypeScript are intentionally handled by dedicated plugins:

- Rust: `rustaceanvim`
- Java: `nvim-java`
- TypeScript/JavaScript: `typescript-tools.nvim`

This avoids duplicate LSP clients and keeps language-specific behavior isolated.

---

## Mason Tools

Common Mason-managed tools include:

- `angular-language-server`
- `bash-language-server`
- `codelldb`
- `debugpy`
- `delve`
- `docker-compose-language-service`
- `dockerfile-language-server`
- `eslint_d`
- `gofumpt`
- `goimports`
- `golangci-lint`
- `google-java-format`
- `gopls`
- `hadolint`
- `intelephense`
- `js-debug-adapter`
- `json-lsp`
- `kotlin-language-server`
- `ktlint`
- `lua-language-server`
- `markdownlint-cli2`
- `marksman`
- `php-cs-fixer`
- `php-debug-adapter`
- `phpcs`
- `phpstan`
- `prettier`
- `prettierd`
- `pyright`
- `ruff`
- `rust-analyzer` (fallback when not provided by `rustup`; still managed by `rustaceanvim`)
- `shellcheck`
- `shfmt`
- `sql-formatter`
- `sqlfluff`
- `sqls`
- `stylua`
- `tombi`
- `yaml-language-server`

---

## Recommended Health Checks

```vim
:checkhealth
:Lazy
:Mason
:LspInfo
:ConformInfo
```

Rust-specific:

```vim
:RustLsp runnables
:RustLsp testables
:RustLsp debuggables
```

DAP:

```vim
:checkhealth dap
```

Treesitter:

```vim
:checkhealth nvim-treesitter
```

---

## Troubleshooting

### Rust analyzer is not found

Check:

```bash
which rust-analyzer
rust-analyzer --version
```

If it is missing:

```bash
rustup component add rust-analyzer rust-src clippy rustfmt
```

### Rust LSP behaves strangely

Make sure `rust_analyzer` is not installed/configured through Mason LSP. Rust should be handled by `rustaceanvim`.

### DAP keymaps do not work

Check:

```vim
:Lazy
```

Then verify that `nvim-dap`, `nvim-dap-ui`, and the required adapter are installed through Mason.

### Treesitter parser errors

Run:

```vim
:TSUpdate
:checkhealth nvim-treesitter
```

### No icons

Install a Nerd Font and configure your terminal to use it.

---

## Design Notes

This setup intentionally separates responsibilities:

| Layer         | Responsibility                                 |
| ------------- | ---------------------------------------------- |
| `lua/config`  | editor options, keymaps, diagnostics, autocmds |
| `lua/plugins` | Lazy.nvim plugin specs                         |
| `lua/core`    | reusable Lua modules used by plugin specs      |

This avoids a common Neovim problem: plugin specs becoming too large and mixing runtime logic, keymaps, adapters, and configuration in one place.

---

## Credits

Built with inspiration from:

- LazyVim
- ThePrimeagen
- TJ DeVries
- The Neovim community
- Rustaceanvim
- Folke's Neovim ecosystem

---

## License

Use, modify, fork, break, fix, and improve freely.
