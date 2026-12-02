# 04 Git: the short aliases
# gs gap gcm gca gcf grc gpf, and lg for lazygit.
Output "04-git.gif"
Output "04-git.txt"

Require dotsandbox
Require git
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1200
Set Height 1450
Set TypingSpeed 55ms

Source "_sandbox.tape"

Type "cd ~/code/narrative-charts && clear" Sleep 400ms Enter Sleep 1s
Type `printf 'print("axis")\n' >> chart.py` Sleep 400ms Enter Sleep 1s
Type "# gs = git status" Enter Sleep 1.5s
Type "gs" Sleep 400ms Enter Sleep 2s
Type "# gap = git add -p: pick what to stage, hunk by hunk" Enter Sleep 1.5s
Type "gap" Sleep 400ms Enter Sleep 2s
Type "y" Enter Sleep 2s
Type "# gcm = git commit -m" Enter Sleep 1.5s
Type `gcm "Draw the axis"` Sleep 400ms Enter Sleep 2s
Type "# Forgot something? gca amends the last commit, keeping its message" Enter Sleep 1.5s
Type "printf '# labels later\n' >> chart.py && git add chart.py && gca" Sleep 400ms Enter Sleep 2s
Type "git log --oneline" Sleep 400ms Enter Sleep 2s
Type "# For older commits: gcf COMMIT, then rebase --autosquash; grc continues" Enter Sleep 1.5s
Type "# gpf pushes with --force-with-lease; lg opens lazygit" Enter Sleep 1.5s
Type `alias | rg -N "='git"` Sleep 400ms Enter Sleep 3s
