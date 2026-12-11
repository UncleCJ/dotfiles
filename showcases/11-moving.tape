# 11 Moving in a document, and back: paragraphs { }, headings ]] [[ (functions in Python),
# gO an outline, marks (ma, 'a), and the jump list (``, Ctrl-O) to return.
# Plain Vim has all of it but gO. Neovim, so dotsandbox needs this Mac's plugins (as 09).
Output "11-moving.gif"
Output "11-moving.txt"

Require dotsandbox
Require nvim
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 760
Set TypingSpeed 55ms

Source "_sandbox.tape"

# A note with headings and paragraphs
Hide
Type "cd ~/Documents/notes" Enter
Type `alias nvim='nvim --cmd "set background=light"'` Enter
Type `printf '# Chart guide\n\nCharts tell one story each. Pick the story first, then the chart.\n\n## Axes\n\nLabel both axes, with units.\nStart bar charts at zero.\n\nLine charts may start elsewhere, but say so.\n\n## Legend\n\nPut the legend below the plot, or label the lines directly.\n\n## Colour\n\nUse few colours, and the same colour for the same thing on every chart.\n\nGrey is for context; colour is for the story.\n\n## Sources\n\nName the data source under every chart.\n' > guide.md && clear` Enter
Sleep 500ms
Show

Type "# Move by paragraph and heading, jump anywhere, and come back" Enter Sleep 1.5s
Type "nvim guide.md" Sleep 400ms Enter Sleep 2.5s
Type "}" Sleep 1s Type "}" Sleep 1s Type "}" Sleep 1s Type "{" Sleep 1.5s
Type "]]" Sleep 1.2s Type "]]" Sleep 1.2s Type "[[" Sleep 1.5s
Type "gO" Sleep 2.5s
Type "/Colour" Sleep 400ms Enter Sleep 1s Enter Sleep 1.5s
Type ":lclose" Sleep 400ms Enter Sleep 1s
Type "ma" Sleep 1s
Type "gg" Sleep 1.2s
Type "'a" Sleep 1.5s
Type "G" Sleep 1.2s
Type "``" Sleep 1.5s
Ctrl+O Sleep 1.5s
Ctrl+O Sleep 1.5s
Type ":q" Sleep 400ms Enter Sleep 1s
Type "# } { next/previous paragraph; ]] [[ next/previous heading (in Python: function)" Enter Sleep 1.5s
Type "# gO lists the headings; Enter on one jumps there, :lclose closes the list" Enter Sleep 1.5s
Type "# ma sets mark a, 'a returns to it; mA (a capital) works across files" Enter Sleep 1.5s
Type "# `` back to where the last jump left; Ctrl-O / Ctrl-I walk the jump list" Enter Sleep 1.5s
Type "# g; returns to the last change; gi to the last insert, in insert mode" Enter Sleep 3s
