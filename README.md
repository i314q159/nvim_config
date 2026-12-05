# MY NEOVIM CONFIG

Neovim config with [lazy.nvim](https://github.com/folke/lazy.nvim), plugin specs organized one file per plugin.
Requires Neovim >= 0.12 (`vim._core.ui2`) and git.

## Structure

```
init.lua              entry point
lua/
├── config/
│   ├── options.lua   vim.o / vim.opt / vim.g
│   ├── keymaps.lua   basic keymaps
│   ├── lazy.lua      lazy.nvim bootstrap and plugin loading
│   └── mirror.lua    shared mirror URL
└── plugins/          one plugin spec per file
    ├── folke/        snacks, which-key, todo-comments, trouble,
    │                 lazydev, flash, ts-comments
    ├── mason-org/    mason, mason-lspconfig
    ├── stevearc/     oil, conform
    ├── echasnovski/  mini.ai, mini.align, mini.diff, mini.hipatterns,
    │                 mini.splitjoin, mini.statusline, mini.surround,
    │                 mini.tabline
    └── others/       all single-plugin authors
```

Authors with several plugins get their own folder; everyone else lives in `others/`.
Each file returns one plugin spec. `config/lazy.lua` scans `lua/plugins/*` and imports
every folder, so adding a new folder needs no code change.

## For Windows

```ps1
./import.ps1          # Clear init.lua + lua/, deploy from this repo to ~/AppData/Local/nvim
./scripts/export.ps1  # Export from ~/AppData/Local/nvim back to this repo
```