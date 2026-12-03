# 08 Vim: what ~/.vimrc gives any Vim, on any machine (no plugins)
# Spelling in prose, Q to reflow a paragraph, , as leader (,e quits), smartcase search.
Output "08-vim.gif"
Output "08-vim.txt"

Require dotsandbox
Require vim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 640
Set TypingSpeed 55ms

Source "_sandbox.tape"

# A note with one long line and a typo
Hide
Type "cd ~/Documents/notes" Enter
Type `printf '# Charts\n\nThe axis needs labels, and teh legend should sit below the plot rather than over it, since the lines run to the right edge.\n' > charts.md && clear` Enter
Sleep 500ms
Show

Type "# vim: spelling is on in Markdown, text and commit messages" Enter Sleep 1.5s
Type "vim charts.md" Sleep 400ms Enter Sleep 2.5s
Type "]s" Sleep 2s
Type "z=" Sleep 3s
Type "1" Sleep 400ms Enter Sleep 2s
Type "Q" Sleep 2.5s
Type "/legend" Sleep 400ms Enter Sleep 2s
Type ":w" Sleep 400ms Enter Sleep 1s
Type ",e" Sleep 1.5s
Type "cat charts.md" Sleep 400ms Enter Sleep 2s
Type "# ]s next misspelling, z= suggestions, zg adds the word to your list" Enter Sleep 1.5s
Type "# Q reflows a paragraph to 79 columns; the line at 80 marks the edge" Enter Sleep 1.5s
Type "# Search ignores case until you type a capital; , is the leader: ,e quits" Enter Sleep 3s
