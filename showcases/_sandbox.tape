# Shared hidden start for the lessons: a clean home with only these dotfiles (dotsandbox),
# plus a little to work with: folders zoxide has seen, a few history entries, a git repo.
# Habit tips triggered while seeding are reset, so the lessons show them.
# Run tapes from this folder (Source paths are relative to it).
Hide
Type "dotsandbox" Enter
Sleep 4s
Type "setopt interactivecomments; export EDITOR=vim" Enter
Type `printf '[user]\n\tname = Demo\n\temail = demo@example.com\n' > ~/.gitconfig.local` Enter
Type "mkdir -p ~/code/narrative-charts/src ~/code/advent-of-code/2026 ~/Documents/notes" Enter
Type "cd ~/code/advent-of-code/2026; cd ~/code/narrative-charts/src; cd ~/code/narrative-charts; cd ~/code/narrative-charts; cd" Enter
Type `for f in *.heic; do magick "$f" -quality 85 "${f%.heic}.jpg"; done` Enter
Type `xmllint --xpath '//title/text()' feed.xml` Enter
Type `cd ~/code/narrative-charts && git init -q && printf 'print("chart")\n' > chart.py && git add . && git commit -qm "First chart" && cd` Enter
Sleep 2s
Type "_habit_shown=(); clear" Enter
Sleep 500ms
Show
