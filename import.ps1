$nvim = "$HOME/AppData/Local/nvim"

rm "$nvim/init.lua" -force -erroraction silentlycontinue
rm "$nvim/lua" -recurse -force -erroraction silentlycontinue

mkdir $nvim -force
cp "$PSScriptRoot/init.lua" "$nvim/init.lua" -force
cp "$PSScriptRoot/lua" $nvim -recurse -force
