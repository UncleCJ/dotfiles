# 09 Neovim: ~/.vimrc plus plugins and code help (~/.config/nvim/init.lua)
# which-key (, then a pause), fzf-lua (,f files), gitsigns, ruff and basedpyright through LSP
# (]d next problem, gra fixes), completion (Ctrl-Y accepts).
# dotsandbox clones this Mac's installed plugins in, so they must be installed here.
Output "09-neovim.gif"
Output "09-neovim.txt"

Require dotsandbox
Require nvim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

# chart.py gains an unused import, uncommitted
Hide
Type "cd ~/code/narrative-charts" Enter
# VHS's terminal doesn't answer Neovim's question about its background colour (kitty does),
# so tell it the background is light
Type `alias nvim='nvim --cmd "set background=light"'` Enter
Type `printf 'import os\nprint("chart")\n' > chart.py && clear` Enter
Sleep 500ms
Show

Type "# nvim: press , and wait, and it lists what follows" Enter Sleep 1.5s
Type "nvim" Sleep 400ms Enter Sleep 3s
Type "," Sleep 3s
Escape Sleep 1s
Type ",f" Sleep 2.5s
Type "chart" Sleep 1.5s Enter Sleep 5s
Type "]d" Sleep 2s
Type "gra" Sleep 3s
# 2 is ruff's "Remove unused import" (1 is basedpyright's "ignore" comment)
Type "2" Sleep 400ms Enter Sleep 2.5s
Type "Go" Sleep 500ms
Type "pri" Sleep 2.5s
Ctrl+Y Sleep 1s
Type `"axis"` Sleep 1s
Escape Sleep 2s
Type "," Sleep 4s
