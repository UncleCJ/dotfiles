# 05 The command line: vi keys, $EDITOR, corrections
# The same vi keys as ~/.inputrc and sshv on the Pis.
Output "05-editing.gif"
Output "05-editing.txt"

Require dotsandbox
Require vim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 640
Set TypingSpeed 55ms

Source "_sandbox.tape"

Type "# Vi mode: Esc for normal mode, then vim motions" Enter Sleep 1.5s
Type "echo the quick brown fox" Sleep 800ms Escape Sleep 500ms Type "0w" Sleep 500ms Type "cw" Sleep 300ms Type "slow" Sleep 500ms Escape Sleep 800ms Enter Sleep 2s
Type "# Long command? Ctrl-X Ctrl-E opens it in $EDITOR; :wq puts it back, Enter runs it" Enter Sleep 1.5s
Type "echo draft one" Sleep 500ms Ctrl+X Ctrl+E Sleep 2s Type "A, now edited" Escape Sleep 1s Type ":wq" Enter Sleep 1.5s Enter Sleep 2s
Type "# Mistyped command names get a correction offered" Enter Sleep 1.5s
Type "cd ~/code/narrative-charts" Sleep 400ms Enter Sleep 1s
Type "gti status" Sleep 400ms Enter Sleep 1.5s
Type "y" Sleep 2s
