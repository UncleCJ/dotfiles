# 12 Files from inside the editor: gf opens the file named under the cursor, Ctrl-^ goes back,
# :e with Tab completion, :w ++p for a new file in a new folder, :vs and Ctrl-W for windows,
# ,b for open buffers. Neovim, so dotsandbox needs this Mac's plugins (as 09).
Output "12-files.gif"
Output "12-files.txt"

Require dotsandbox
Require nvim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

# The project gains a README that names its source files
Hide
Type "cd ~/code/narrative-charts" Enter
Type `alias nvim='nvim --cmd "set background=light"'` Enter
Type `printf '# narrative-charts\n\nCharts that tell one story each.\n\nThe axis code lives in src/axis.py, the legend in src/legend.py.\n' > README.md` Enter
Type `printf 'def draw_axis(colour):\n    print("axis", colour)\n' > src/axis.py` Enter
Type `printf 'def draw_legend(colour):\n    print("legend", colour)\n' > src/legend.py && clear` Enter
Sleep 500ms
Show

Type "# Open files from inside the editor, and go back" Enter Sleep 1.5s
Type "nvim README.md" Sleep 400ms Enter Sleep 2.5s
Type "/src" Sleep 400ms Enter Sleep 1s
Type "gf" Sleep 2s
Ctrl+^ Sleep 2s
Type ":e src/le" Sleep 600ms Tab Sleep 1.5s Enter Sleep 2s
Ctrl+O Sleep 2s
Type ":e docs/plan.md" Sleep 400ms Enter Sleep 1.5s
Type "i# Plan" Sleep 400ms Escape Sleep 500ms
Type ":w ++p" Sleep 400ms Enter Sleep 2s
Type ":vs src/axis.py" Sleep 400ms Enter Sleep 2s
Ctrl+W Type "w" Sleep 1.5s
Type ",b" Sleep 3s
Escape Sleep 1s
Type ":qa" Sleep 400ms Enter Sleep 1s
Type "ls docs" Sleep 400ms Enter Sleep 1.5s
Type "# gf opens the file named under the cursor; Ctrl-^ goes back" Enter Sleep 1.5s
Type "# :e path, Tab completes; :w ++p also makes a new file's folder" Enter Sleep 1.5s
Type "# :vs / :sp split; Ctrl-W w next window, Ctrl-W o keep only this one" Enter Sleep 1.5s
Type "# ,f finds a file, ,b an open one; Ctrl-O goes back across files" Enter Sleep 3s
