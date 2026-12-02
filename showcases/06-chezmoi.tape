# 06 Changing a setting: chezmoi
# Runs against your real home (no sandbox), so its output differs per machine; it only reads.
Output "06-chezmoi.gif"
Output "06-chezmoi.txt"

Require chezmoi
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1200
Set Height 760
Set TypingSpeed 55ms

Hide Type "setopt interactivecomments; clear" Enter Show
Type "# Live files like ~/.zshrc come from ~/Documents/dotfiles/home" Enter Sleep 1.5s
Type "chezmoi managed | head -n 8" Sleep 400ms Enter Sleep 2s
Type "# What differs between the repo and the live files?" Enter Sleep 1.5s
Type "chezmoi status" Sleep 400ms Enter Sleep 2s
Type "# To change a setting: chezmoi edit ~/.tmux.conf, then chezmoi apply" Enter Sleep 1.5s
Type "# Or edit the live file, then: chezmoi re-add ~/.tmux.conf" Enter Sleep 1.5s
Type "# Then commit in the repo; chezmoi cd opens a shell there" Enter Sleep 1.5s
Type "chezmoi cd" Sleep 400ms Enter Sleep 1.5s
Type "gs" Sleep 400ms Enter Sleep 2s
Type "exit" Sleep 400ms Enter Sleep 1s
