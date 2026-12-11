# 14 The shell from inside the editor: !ip sort filters a paragraph, :w !sh runs the selected
# lines, :r !cmd inserts output, :!python3 % runs this file, :split | terminal opens a shell
# (Ctrl-\ Ctrl-N to leave it). Neovim, so dotsandbox needs this Mac's plugins (as 09).
Output "14-shell.gif"
Output "14-shell.txt"

Require dotsandbox
Require nvim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

# A note with an unsorted list and a command to run
Hide
Type "cd ~/Documents/notes" Enter
Type `alias nvim='nvim --cmd "set background=light"'` Enter
Type `printf '# Tools\n\npandas\naltair\nnumpy\nmatplotlib\n\nCount the projects:\n\n    ls ~/code | wc -l\n\nThe projects:\n' > tools.md && clear` Enter
Sleep 500ms
Show

Type "# Run shell commands on the text, and from it" Enter Sleep 1.5s
Type "nvim tools.md" Sleep 400ms Enter Sleep 2.5s
Type "/pandas" Sleep 400ms Enter Sleep 1s
Type "!ip" Sleep 1.5s Type "sort" Sleep 800ms Enter Sleep 2s
Type "/ls" Sleep 400ms Enter Sleep 800ms
Type "V" Sleep 800ms Type ":w !sh" Sleep 1s Enter Sleep 2.5s
Enter Sleep 800ms
Type "G" Sleep 400ms
Type ":r !ls ~/code" Sleep 600ms Enter Sleep 2s
Type ":split | terminal" Sleep 600ms Enter Sleep 2s
Type "i" Sleep 400ms
Type "git -C ~/code/narrative-charts log --oneline" Sleep 400ms Enter Sleep 2s
Ctrl+\ Ctrl+N Sleep 800ms
Type "k" Sleep 1.5s
Type "i" Sleep 400ms Type "exit" Sleep 400ms Enter Sleep 1.5s
Enter Sleep 1s
Type ":w" Sleep 400ms Enter Sleep 600ms
Type ":cd ~/code/narrative-charts" Sleep 400ms Enter Sleep 800ms
Type ":e chart.py" Sleep 400ms Enter Sleep 1.5s
Type ":!python3 %" Sleep 600ms Enter Sleep 2.5s
Enter Sleep 800ms
Type ":xa" Sleep 400ms Enter Sleep 1s
Type "cat tools.md" Sleep 400ms Enter Sleep 2s
Type "# !ip then a command filters the paragraph through it: sort, fmt, column -t" Enter Sleep 1.5s
Type "# Select lines, :w !sh runs them; :r !cmd inserts a command's output below" Enter Sleep 1.5s
Type "# :!python3 % runs this file; :split | terminal a shell, Ctrl-\ Ctrl-N leaves it" Enter Sleep 3s
