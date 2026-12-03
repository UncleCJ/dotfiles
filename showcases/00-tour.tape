# Tour: a minute with the new setup
# One taste of each lesson; watch the others for the why.
Output "00-tour.gif"
Output "00-tour.txt"

Require dotsandbox
Require zoxide
Require atuin
Require eza
Require bat
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

Type "# ll: listing with git status (eza)" Enter Sleep 1.5s
Type "cd ~/code/narrative-charts && ll" Sleep 400ms Enter Sleep 2s
Type "# z jumps to folders you visit; no full path needed" Enter Sleep 1.5s
Type "z adv" Sleep 400ms Enter Sleep 2s
Type "# Ctrl-R: search all history (atuin)" Enter Sleep 1.5s
Ctrl+R Sleep 1s Type "heic" Sleep 2.5s Escape Sleep 1s
Type "# gs, gap, gca ...: short git; see lesson 04" Enter Sleep 1.5s
Type "z narr && gs" Sleep 400ms Enter Sleep 2s
Type "# bat: cat with colours" Enter Sleep 1.5s
Type "bat chart.py" Sleep 400ms Enter Sleep 2.5s
