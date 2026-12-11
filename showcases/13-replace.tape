# 13 Search and replace: in a file (* then :%s//new/g, previewed as you type) and across the
# project (,* to look, :grep into the quickfix list, :cdo s/old/new/ | update to change).
# Neovim, so dotsandbox needs this Mac's plugins (as 09).
Output "13-replace.gif"
Output "13-replace.txt"

Require dotsandbox
Require nvim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

# The chart calls draw_axis, defined in src/axis.py, committed
Hide
Type "cd ~/code/narrative-charts" Enter
Type `alias nvim='nvim --cmd "set background=light"'` Enter
Type `printf 'from src.axis import draw_axis\nfrom src.legend import draw_legend\n\ncolour = "blue"\ndraw_axis(colour)\ndraw_legend(colour)\nprint("chart", colour)\n' > chart.py` Enter
Type `printf 'def draw_axis(colour):\n    print("axis", colour)\n' > src/axis.py` Enter
Type `printf 'def draw_legend(colour):\n    print("legend", colour)\n' > src/legend.py` Enter
Type `git add . && git commit -qm "Axis and legend" && clear` Enter
Sleep 500ms
Show

Type "# Rename in one file, then across the project" Enter Sleep 1.5s
Type "nvim chart.py" Sleep 400ms Enter Sleep 2.5s
Type "4G" Sleep 800ms
Type "*" Sleep 1.5s
Set TypingSpeed 120ms
Type ":%s//color/g" Sleep 2.5s
Set TypingSpeed 55ms
Enter Sleep 2s
Type "gg" Sleep 400ms Type "/draw_axis" Sleep 400ms Enter Sleep 1s
Type ",*" Sleep 3.5s
Escape Sleep 1s
Type ":grep " Sleep 400ms Ctrl+R Ctrl+W Sleep 1.5s Enter Sleep 2s
Type ":copen" Sleep 400ms Enter Sleep 2.5s
Type ":cdo s/draw_axis/render_axis/g | update" Sleep 600ms Enter Sleep 2.5s
Type ":xa" Sleep 400ms Enter Sleep 1s
Type "git diff --stat" Sleep 400ms Enter Sleep 2s
Type "# * searches the word under the cursor; :%s//new/g replaces it" Enter Sleep 1.5s
Type "# cgn changes the next match, . repeats it; /gc asks at each" Enter Sleep 1.5s
Type "# ,* shows the word across the project; :grep Ctrl-R Ctrl-W lists it" Enter Sleep 1.5s
Type "# :copen, :cnext walk the list; :cdo s/old/new/g | update changes all" Enter Sleep 3s
