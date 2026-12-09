# nvim-config

My personal Neovim setup for competitive programming (C++) and web development (TypeScript/React, Node, Python), themed with Catppuccin Mocha.

## Features

- **Theme & UI**: Catppuccin Mocha, lualine statusline, bufferline tabs, dashboard, indent guides, notifications, smear-cursor trail
- **Code intelligence**: LSP via Mason for C++, TypeScript/React, ESLint, Python, HTML/CSS, Tailwind, JSON and Lua
- **Completion**: blink.cmp with snippets, docs popup and signature help
- **Syntax**: Treesitter highlighting and sticky function context
- **Competitive programming**: CompetiTest to receive problems from the browser and run all sample tests, plus a `cp` snippet with my C++ template
- **Git**: gitsigns markers and hunk actions, Lazygit in a floating window
- **Navigation**: Neo-tree file explorer, Telescope fuzzy finder, flash.nvim jumps
- **Editing**: autopairs, surround, TODO highlighting, Trouble diagnostics list, autosave
- **Formatting**: conform.nvim (clang-format, prettierd, ruff, stylua), format-on-save off by default

## Requirements

- Neovim **0.11+**
- A [Nerd Font](https://www.nerdfonts.com/) (I use MesloLGS NF)
- `git`, `make` and a C compiler (Xcode Command Line Tools on macOS)
- Node.js and Python 3 (for language servers)
- `ripgrep`, `fd` and `lazygit`:

```bash
brew install ripgrep fd lazygit
```

- For competitive programming: the [Competitive Companion](https://github.com/jmerle/competitive-companion) browser extension

## Installation

```bash
# back up your current config first
mv ~/.config/nvim ~/.config/nvim.bak

git clone https://github.com/MoohammedAli/nvim-config.git ~/.config/nvim
nvim
```

Plugins install automatically on first launch. Language servers and formatters install in the background (`:Mason` to watch).

## Structure

```
init.lua              entry point
lua/config/           options, keymaps, autocmds, lazy.nvim bootstrap
lua/plugins/          one file per area (ui, lsp, completion, cp, git, ...)
snippets/cpp.json     custom C++ snippets (cp, tc, rv, fastio)
templates/cp.cpp      template for problems received with CompetiTest
```

## Keymaps

Leader key is `Space`. Press it and wait to see every shortcut (which-key).

### General

| Keys | Action |
|---|---|
| `Space w` / `Space q` | Save / quit |
| `Space e` | File explorer |
| `Space ff` / `Space fg` | Find file / search text |
| `Space fb` / `Space fr` | Open buffers / recent files |
| `Shift h` / `Shift l` | Previous / next buffer |
| `Space bd` | Close buffer |
| `Ctrl h/j/k/l` | Move between splits |
| `s` | Flash jump |
| `Space t` or `Ctrl \` | Floating terminal |

### Code

| Keys | Action |
|---|---|
| `gd` / `K` | Go to definition / hover docs |
| `grr` / `Space cn` | References / rename |
| `Space ca` | Code action |
| `Space cf` | Format file |
| `Space cr` | Compile and run current file (C++, C, Python, JS) |
| `Space cd` / `Space xx` | Line diagnostics / all diagnostics |

### Competitive programming

| Keys | Action |
|---|---|
| `Space pp` | Receive problem from the browser |
| `Space pc` | Receive a whole contest |
| `Space pr` | Run all testcases |
| `Space pa` / `Space pe` | Add / edit testcase |

Type `cp` in an empty `.cpp` file to insert the template.

### Git

| Keys | Action |
|---|---|
| `Space gg` | Lazygit |
| `]h` / `[h` | Next / previous change |
| `Space gp` | Preview change |
| `Space gb` | Blame line |

### Toggles

| Keys | Action |
|---|---|
| `Space uf` | Format on save |
| `Space uc` | Autocomplete popup (`Ctrl Space` opens it manually) |
