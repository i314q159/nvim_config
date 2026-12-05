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
└── plugins/          plugins, split by category
```

## For Windows

```ps1
./import.ps1          # Deploy to ~/AppData/Local/nvim
./scripts/export.ps1  # Export from ~/AppData/Local/nvim back to the repo
./sync.ps1            # Commit and push
```
