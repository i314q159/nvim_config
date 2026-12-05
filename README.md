# MY NEOVIM CONFIG

Directory structure:

```
init.lua              entry point
lua/
├── config/
│   ├── options.lua   vim.o / vim.opt / vim.g
│   ├── keymaps.lua   basic keymaps
│   ├── lazy.lua      lazy.nvim bootstrap and plugin loading
│   └── mirror.lua    shared mirror URL
└── plugins/          one file per plugin
    ├── folke/        folke/* plugins
    │   ├── snacks.lua
    │   ├── which-key.lua
    │   ├── todo-comments.lua
    │   ├── trouble.lua
    │   ├── lazydev.lua
    │   └── flash.lua
    ├── mason-org/    mason-org/* plugins
    │   ├── mason.lua
    │   └── mason-lspconfig.lua
    ├── stevearc/     stevearc/* plugins
    │   ├── oil.lua
    │   └── conform.lua
    └── others/       single-plugin authors
        └── <plugin>.lua
```

## For Windows

```ps1
./import.ps1          # Deploy to ~/AppData/Local/nvim
./scripts/export.ps1  # Export from ~/AppData/Local/nvim back to the repo
./sync.ps1            # Commit and push
```
