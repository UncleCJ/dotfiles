# 03 Finding: fd, rg, bat
# find was typed 263 times, grep 854; grep and find stay for scripts and bare machines.
Output "03-finding.gif"
Output "03-finding.txt"

Require dotsandbox
Require fd
Require rg
Require bat
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1200
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

Type "cd ~/code/narrative-charts" Sleep 400ms Enter Sleep 1s
Type "# Old: find with -name and quotes" Enter Sleep 1.5s
Type "find . -name '*.py'" Sleep 400ms Enter Sleep 2s
Type "# New: fd; skips .git and ignored files" Enter Sleep 1.5s
Type "fd -e py" Sleep 400ms Enter Sleep 2s
Type "# Old: grep -rn, which also searches .git" Enter Sleep 1.5s
Type "grep -rn chart ." Sleep 400ms Enter Sleep 2.5s
Type "# New: rg; recursive, line numbers, skips .git" Enter Sleep 1.5s
Type "rg chart" Sleep 400ms Enter Sleep 2s
Type "# bat: cat with syntax colours and git changes" Enter Sleep 1.5s
Type "bat chart.py" Sleep 400ms Enter Sleep 2.5s
