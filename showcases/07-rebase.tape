# 07 Rebase: rework a branch's own commits (gri) or move them (gro)
# gri = git ri: rebase -i from where the branch left main, which stays put (--keep-base).
# gro = git onto NEW [OLD]: rebase --onto, OLD defaulting to where the branch left main.
Output "07-rebase.gif"
Output "07-rebase.txt"

Require dotsandbox
Require git
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 840
Set TypingSpeed 55ms

Source "_sandbox.tape"

# A branch with two commits; main gains one meanwhile
Hide
Type "cd ~/code/narrative-charts && git switch -qc labels" Enter
Type `printf 'labels = []\n' > labels.py && git add . && git commit -qm "Add labels"` Enter
Type `printf 'print("labels")\n' >> chart.py && git commit -qam "Draw the labels"` Enter
Type `git switch -q main && printf 'legend = 1\n' > legend.py && git add . && git commit -qm "Add a legend" && git switch -q labels` Enter
Type "clear" Enter
Sleep 500ms
Show

Type "# labels left main at First chart; main moved on" Enter Sleep 1.5s
Type "git log --oneline --graph --all" Sleep 400ms Enter Sleep 2.5s
Type "# Fix an older commit: gcf commits a fixup for it" Enter Sleep 1.5s
Type `echo 'labels = [1]' > labels.py && gcf HEAD~1 -a` Sleep 400ms Enter Sleep 2s
Type "# gri: rebase -i from where labels left main" Enter Sleep 1.5s
Type "gri" Sleep 400ms Enter Sleep 3s
Type ":wq" Sleep 400ms Enter Sleep 2s
Type "git log --oneline --graph --all" Sleep 400ms Enter Sleep 2.5s
Type "# gro main: move labels' own commits onto main" Enter Sleep 1.5s
Type "gro main" Sleep 400ms Enter Sleep 2s
Type "git log --oneline --graph --all" Sleep 400ms Enter Sleep 2.5s
Type "# gro NEW OLD: only those after OLD (gro main HEAD~1)" Enter Sleep 3s
