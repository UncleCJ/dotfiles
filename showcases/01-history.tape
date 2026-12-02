# 01 History: Ctrl-R instead of history | grep
# history | grep was typed 88 times; atuin searches every shell's history.
Output "01-history.gif"
Output "01-history.txt"

Require dotsandbox
Require atuin
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1200
Set Height 640
Set TypingSpeed 55ms

Source "_sandbox.tape"

Type "# Old: history | grep, then copy and edit the line" Enter Sleep 1.5s
Type "history | grep magick" Sleep 400ms Enter Sleep 2.5s
Type "# New: Ctrl-R, then any part of the command" Enter Sleep 1.5s
Ctrl+R Sleep 1s Type "quality" Sleep 2.5s
# (Tab puts the match on the line to edit; Enter runs it)
Tab Sleep 2s Ctrl+C Sleep 1s
Type "# Up arrow stays plain zsh history, for the last few commands" Enter Sleep 2.5s
