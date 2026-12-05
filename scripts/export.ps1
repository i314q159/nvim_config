$root = Split-Path -Parent $PSScriptRoot
cp ~/AppData/Local/nvim/init.lua "$root/init.lua" -Force
cp ~/AppData/Local/nvim/lua $root -Recurse -Force
