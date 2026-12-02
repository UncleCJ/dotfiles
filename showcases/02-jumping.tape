# 02 Jumping: z instead of cd chains
# cd .. was typed 129 times, cd X && ls 238 times.
Output "02-jumping.gif"
Output "02-jumping.txt"

Require dotsandbox
Require zoxide
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1200
Set Height 640
Set TypingSpeed 55ms

Source "_sandbox.tape"

Type "# Old: full paths and cd .." Enter Sleep 1.5s
Type "cd ~/code/narrative-charts/src" Sleep 400ms Enter Sleep 2s
Type "cd .." Sleep 400ms Enter Sleep 2s
Type "# New: z and part of a folder name; it learns where you go" Enter Sleep 1.5s
Type "z adv" Sleep 400ms Enter Sleep 2s
Type "z narr" Sleep 400ms Enter Sleep 2s
Type "# .. and ... go up one or two levels" Enter Sleep 1.5s
Type "z src && ..." Sleep 400ms Enter Sleep 2s
Type "# zi: pick from the list interactively (fzf)" Enter Sleep 1.5s
Type "zi" Sleep 400ms Enter Sleep 2.5s Escape Sleep 1s
