# Neovim Config

A clean, minimal, IDE-like Neovim setup that matches the rest of the system
(no AI, no bloat — just the essentials).

## Features

- **Wallpaper-driven theme** — the colorscheme (`colors/noctalia.lua`) is
  derived from the noctalia-generated kitty theme, so nvim follows the
  wallpaper like the bar, borders, and terminal. Transparent background so
  the terminal's frosted look shows through. Restart nvim after a wallpaper
  change to pick up new colors.
- **File browser** — neo-tree sidebar (`<leader>e`), git status icons
- **Fuzzy finder** — Telescope: `<leader>ff` files, `<leader>fg` grep,
  `<leader>fb` buffers
- **LSP** — TypeScript/React, Python, Lua, Docker, YAML, JSON, Bash,
  Markdown, Java (jdtls), Rust (rust-analyzer). Servers install via Mason
  (`:Mason`). Keymaps: `gd` definition, `K` hover, `gr` references,
  `<leader>rn` rename, `<leader>ca` code action
- **Autocomplete** — blink.cmp (LSP + path + snippets + buffer)
- **Formatting** — conform on save (prettierd, black, rustfmt, stylua,
  shfmt, taplo); `<leader>f` to format manually
- **Git** — gitsigns inline diff signs, `<leader>gg` opens lazygit in a
  floating terminal
- **Tabs** — bufferline, IDE-style
- **Extras** — which-key hints, comment toggling (`gc`), autopairs, indent
  guides, floating terminal (`<leader>t`)

## Keymaps (leader = Space)

| Keys | Action |
|---|---|
| `<leader>e` | File browser toggle |
| `<leader>ff` / `fg` / `fb` | Find files / grep / buffers |
| `<leader>gg` | lazygit (floating) |
| `<leader>t` | Terminal (floating) |
| `gd` / `K` / `gr` | Definition / hover / references |
| `<leader>rn` / `ca` | Rename / code action |
| `<leader>f` | Format |
| `<leader>q` | Close buffer |
| `<leader>[` / `]` | Previous / next buffer |
| `Ctrl+h/j/k/l` | Window navigation |

## First run

Plugins install automatically on first launch (lazy.nvim). LSP servers and
formatters install via Mason — run `:MasonInstallAll` once, or just open a
file of that language and it prompts. Java (jdtls) is the heavy one
(~500MB).

## Requirements

- Neovim 0.10+
- A Nerd Font for icons (e.g. MesloLG Nerd Font)
- [noctalia](https://noctalia.dev) for the wallpaper-driven theme (falls
  back to a dark teal palette if the kitty theme file is missing)
