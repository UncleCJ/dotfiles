# TSV from the shell

One header line, then one record per line, columns separated by a tab. Plain text: every Unix
tool reads it, git diffs it, and no quoting rules apply (so fields must not hold tabs or newlines).

```
artist	title	plays
Low	Words	12
Can	Vitamin C	7
```

## Look and slice

| Task | Command |
|---|---|
| Header / data only | `head -1 f.tsv` / `tail -n +2 f.tsv` |
| Columns 1 and 3 | `cut -f1,3 f.tsv` |
| View aligned | `column -t -s$'\t' f.tsv \| less -S` |
| Random sample | `tail -n +2 f.tsv \| shuf -n 5` |
| Count rows | `tail -n +2 f.tsv \| wc -l` |

## awk

Always `-F'\t' -v OFS='\t'`; `NR>1` skips the header.

```sh
awk -F'\t' 'NR>1 && $3 >= 10' f.tsv                        # filter rows by a column
awk -F'\t' 'NR>1 && $1 == "Low"' f.tsv                     # exact match on a column
awk -F'\t' 'NR>1 {s += $3} END {print s}' f.tsv            # sum
awk -F'\t' -v OFS='\t' 'NR>1 {n[$1] += $3} END {for (k in n) print k, n[k]}' f.tsv  # group
awk -F'\t' 'NR>1 && length($2) > 40' f.tsv                 # long titles
awk -F'\t' 'NF != 3 {print FILENAME": "FNR": "NF" fields"}' f.tsv  # check the shape
```

## Count, sort, filter by a list

```sh
tail -n +2 f.tsv | cut -f1 | sort | uniq -c | sort -rn | head   # most frequent values
tail -n +2 f.tsv | sort -t$'\t' -k3,3nr                          # by column 3, numeric, descending
grep -F -x -f wanted.txt names.txt          # lines equal to one in the list
grep -F -x -v -f seen.txt names.txt         # lines not in the list
grep -F -f wanted.txt f.tsv                 # rows containing any listed string (anywhere!)
awk -F'\t' 'NR==FNR {w[$1]; next} $1 in w' wanted.txt f.tsv   # match on column 1 exactly
```

`join` merges two files on a shared column; both must be sorted on it, the same way:

```sh
join -t$'\t' -1 1 -2 1 <(tail -n +2 a.tsv | sort -t$'\t' -k1,1) \
                       <(tail -n +2 b.tsv | sort -t$'\t' -k1,1)
```

## Anything harder: Python

```python
import csv, sys, unicodedata

with open("f.tsv", newline="", encoding="utf-8", errors="surrogateescape") as f:
    for row in csv.DictReader(f, delimiter="\t"):
        name = unicodedata.normalize("NFC", row["artist"])
```

Writing: `csv.writer(sys.stdout, delimiter="\t", lineterminator="\n")`.
Add `quoting=csv.QUOTE_NONE` (reading and writing) if fields may start with `"`.

## Pitfalls

- **Tabs or newlines inside a field** shift columns or split records. Check with the `NF`
  line above; replace them (`tr '\t\n' '  '`) when exporting.
- **The header** sorts and counts like data: strip it with `tail -n +2` first.
- **Mixed encodings** (e.g. Latin-1 names from an old NAS or SMB share): Python fails on
  strict UTF-8. `errors="surrogateescape"` reads the odd bytes and writes them back unchanged.
- **NFC vs NFD**: `å` can be one code point (NFC) or `a` plus a ring (NFD, common from macOS
  file systems). They look alike but don't compare equal: normalise both sides to NFC before
  matching (`unicodedata.normalize`, or `uconv -x NFC` / `iconv -f UTF-8-MAC -t UTF-8`).
- **`column -t` hides things**: macOS `column` merges empty fields (`a<TAB><TAB>c` shows as
  two columns), and it hides trailing spaces and lookalike characters. Check with `cut`, `awk`
  or `cat -A` (GNU) / `cat -vet` (BSD).
- **Locale**: `sort`, `uniq` and `join` follow `LC_COLLATE`; `LC_ALL=C sort` for byte order,
  and use the same setting on both sides of a `join`.
- **BSD vs GNU**: on this Mac `sed` is GNU (Homebrew's comes first on PATH), but `awk`, `sort`,
  `cut`, `join`, `column` and `grep` are Apple's BSD ones; `shuf` is from Homebrew's coreutils.
  The Pis have GNU throughout. The commands on this sheet run on both; `$'\t'` needs bash, zsh
  or ksh (in fish: `\t` unquoted).
