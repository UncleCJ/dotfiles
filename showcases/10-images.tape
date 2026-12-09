# 10 Images: diagram writes them, ocr and vision read them back as text
# A reminder of the syntaxes diagram takes, and of the two readers. macOS only (ocr, vision).
Output "10-images.gif"
Output "10-images.txt"

Require dotsandbox
Source "_theme.tape"
Set Shell "zsh"
Set FontSize 18
Set Width 1400
Set Height 980
Set TypingSpeed 45ms
Set WaitTimeout 120s

Source "_sandbox.tape"

# The real caches, warmed here: uv's matplotlib, mermaid-cli's Chrome, vision's compiled binary
# (a new build's first run takes ~50 s). Wait is for the prompt: "%", then perhaps an exit code.
Hide
Type "export XDG_CACHE_HOME=~$USER/.cache" Enter
Type "mkdir -p ~/code/pics && cd ~/code/pics" Enter
Type `print 'flowchart LR\n  Login --> Auth[Auth API] --> DB[(Users)]' > login.mmd` Enter
Type `print 'day,visits\n1,3\n2,5\n3,4\n4,8' > visits.csv` Enter
Type "diagram login.mmd visits.csv >/dev/null; vision login.png >/dev/null; rm -f *.png" Enter
Wait /%\s*(\d+ ↵)?\s*$/
Type "clear" Enter
Sleep 500ms
Show

Type "# diagram SOURCE writes a PNG and prints its path" Enter Sleep 1s
Type "# Shorthand: Graphviz edges, without the digraph { } around them" Enter Sleep 1s
Type "diagram -o chain.png 'Login -> Auth -> DB'" Sleep 400ms Enter
Wait /%\s*(\d+ ↵)?\s*$/ Sleep 2s
Type "# Mermaid, as GitHub renders it: a .mmd file, or the mermaid blocks in a .md" Enter Sleep 1s
Type "cat login.mmd" Sleep 400ms Enter Sleep 1.5s
Type "diagram login.mmd" Sleep 400ms Enter
Wait /%\s*(\d+ ↵)?\s*$/ Sleep 2s
Type "# Data in columns, the first is x; -k line (default), bar or scatter" Enter Sleep 1s
Type "head -3 visits.csv" Sleep 400ms Enter Sleep 1.5s
Type "diagram -k bar visits.csv" Sleep 400ms Enter
Wait /%\s*(\d+ ↵)?\s*$/ Sleep 2s
Type "# Also: .dot (Graphviz), .py (matplotlib); -o x.svg; -s shows it in kitty" Enter Sleep 1.5s
Type "# ocr reads the words back" Enter Sleep 1s
Type "ocr login.png" Sleep 400ms Enter Sleep 2s
Type "# vision reads the layout: KIND x y w h, 0-1 from the top left" Enter Sleep 1s
Type "vision --text --rects login.png" Sleep 400ms Enter
Wait /%\s*(\d+ ↵)?\s*$/ Sleep 2s
Type "# vision --help: shapes, barcodes, labels, faces, tables; --json" Enter Sleep 3s
