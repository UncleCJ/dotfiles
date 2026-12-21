# 15 Objects: PowerShell's pipe carries objects, not text
# The POSIX reflex is ls | grep | sort | awk on text; PowerShell filters and sorts on properties.
# Plain PowerShell (VHS starts pwsh without a profile), so it renders on macOS or Linux too;
# the repo's profile is Windows-only. On Windows `ls` is Get-ChildItem; on macOS it is /bin/ls,
# so the lesson uses the cmdlet's own name. The culture is fixed, so numbers read the same
# whatever the machine's locale.
Output "15-objects.gif"
Output "15-objects.txt"

Require pwsh
Source "_theme.tape"
Set Shell "pwsh"
Set FontSize 18
Set Width 1400
Set Height 1100
Set TypingSpeed 55ms

# A folder with four files of fixed sizes; not shown in the GIF
Hide
Type "[cultureinfo]::CurrentCulture = 'en-US'; $d = Join-Path ([IO.Path]::GetTempPath()) 'objects-demo'; Remove-Item -Recurse -Force $d -ErrorAction Ignore; New-Item -ItemType Directory $d | Out-Null; Set-Location $d" Enter
Type "foreach ($f in @{ 'notes.md' = 300; 'chart.py' = 2100; 'data.csv' = 12400; 'photo.jpg' = 48000 }.GetEnumerator()) { Set-Content -NoNewline -Path $f.Key -Value ('x' * $f.Value) }" Enter
Sleep 1s
Type "Clear-Host" Enter
Sleep 500ms
Show

Type "# Find commands by verb or noun instead of guessing names" Enter Sleep 1.5s
Type "Get-Command -Noun ChildItem, Content" Sleep 400ms Enter Sleep 2s
Type "# What does a file object carry? Get-Member lists its properties" Enter Sleep 1.5s
Type "Get-ChildItem | Get-Member -Name Name, Length, Extension" Sleep 400ms Enter Sleep 2.5s
Type "# Old: ls -l | awk '$5 > 1024' | sort -k5 -n; new: filter and sort on a property" Enter Sleep 1.5s
Type "Get-ChildItem | Where-Object Length -gt 1KB | Sort-Object Length -Descending | Select-Object Name, Length" Sleep 400ms Enter Sleep 2.5s
Type "# Old: du or awk to add up; new: Measure-Object" Enter Sleep 1.5s
Type "Get-ChildItem | Measure-Object Length -Sum | Select-Object Count, Sum" Sleep 400ms Enter Sleep 2.5s
