# Shell idioms and building blocks

A reference for composing robust shell pipelines and helpers from small parts,
in the spirit of the original UNIX building-block philosophy.
Portable (POSIX `sh`) unless noted; Bash-specific features and GNU-only flags are marked.
Many examples come from one shell history (2023–2026), reviewed for habits worth keeping.

## Guiding principle

Before adding a pipe, ask: **what is one item, and how does the next command**
**know where it ends?** A newline per record, a NUL per pathname, or a word per
argument — the shape of the data determines which tools compose cleanly.

Five operations recur in almost every pipeline:

- **Select** — choose items (files, lines, commits).
- **Map** — transform each item (extract a field, rewrite a path).
- **Group** — collect items by a key.
- **Reduce** — combine many items into one result (count, sum, max).
- **Branch** — route the same data to two consumers.

Recognising which operation a stage performs matters more than memorising
flags.

## Arguments, streams, and when to choose which

### Brace expansion produces arguments, not a stream

```sh
for ext in mp3 flac ogg; do
    printf '<%s>\n' "$ext"
done
```

Brace expansion in Bash (`{mp3,flac,ogg}`) likewise produces separate words.
There is no need to pipe them through `while read` — `for` already iterates
over arguments.

### Joining array elements (Bash)

```sh
exts=(mp3 flac ogg)

# One word per element:
printf '%s\n' "${exts[@]}"

# Joined by the first character of IFS:
(IFS=,; printf '%s\n' "${exts[*]}")
```

The parentheses run the `IFS` change in a subshell so it does not leak.
In fish, the equivalent is `string join ',' -- $exts`.

**Joining is not quoting.** Joining with `,` does not produce valid CSV for
arbitrary fields; joining with `|` does not escape regex metacharacters.
Use a proper encoder or `grep -F -e "$a" -e "$b"` for literal alternation.

### Use `while read` when the producer emits records

```sh
while IFS= read -r line; do
    printf '<%s>\n' "$line"
done < names.txt
```

`IFS=` preserves leading/trailing whitespace; `-r` keeps backslashes literal.
In Bash, `producer | while ...` runs the loop in a subshell, so variables set
inside it are lost afterward. Reading from a file or process substitution
(`done < <(producer)`) avoids that.

### Prefer arguments over streams for filenames

```sh
# Direct: no stream, no quoting issues
find . -type f -name '*.gz' -exec gzip -t -- {} +

# When a stream is needed: NUL-delimited (GNU grep -Z, GNU sed -i)
grep -rlZ -e TODO -- ./*.txt | xargs -0 sed -i 's/TODO/DONE/g'
```

`-print0` / `-Z` on the producer and `-0` on `xargs` form a safe pair.
Plain `xargs` interprets whitespace, quotes, and backslashes in filenames.
GNU `xargs -r` suppresses invocation when there is no input.

## Subshells, grouping, substitution, and `exec`

Four constructs that look similar but serve different purposes:

### `{ ...; }` — grouping without a subshell

Commands run in the current shell. Side effects (variable assignments, `cd`)
persist.

```sh
{ printf 'header\n'; cat data.txt; } > combined.txt
```

### `( ... )` — grouping in a subshell

Commands run in a copy of the current shell. Side effects do not persist.

```sh
(cd /tmp && pwd)   # prints /tmp; the caller's directory is unchanged
```

Useful inside function bodies to contain temporary variables and allow `exit`
without killing an interactive session.

### `$( ... )` — command substitution

Also a subshell, but its purpose is to **capture stdout as a value**,
stripping trailing newlines.

```sh
dir=$(cd /tmp && pwd)   # dir holds "/tmp"; caller's directory is unchanged
```

### `exec` — replace the current shell

```sh
exec git rebase -i "$@" -- "$base"
```

The script's shell process is replaced by Git. There is no script left to
resume. Appropriate at the end of a wrapper script; dangerous inside a
brace-bodied function called from an interactive session, where it would
replace the login shell.

## Function definition syntax

```sh
name() { body; }     # body runs in the current shell
name() ( body )       # body runs in a subshell
```

The empty `()` is a syntax marker meaning "this is a function definition."
It is not a parameter list. Arguments arrive as `$1`, `$2`, `"$@"`.

The body must be a compound command — either `{ ...; }` or `( ... )`.
Inside a brace body, use `return` to leave the function; `exit` would
terminate the calling shell. Inside a parenthesized body, `exit` ends
the subshell safely.

In fish, functions use `function name ... end`. For helpers that must work
from any shell, an executable script with a `#!/bin/sh` shebang on `PATH`
is the portable choice.

## `export` and variable visibility

```sh
demo=hello

(printf '%s\n' "$demo")          # hello — subshell inherits shell variables
sh -c 'echo "${demo-unset}"'     # unset — a new process does not

export demo
sh -c 'echo "${demo-unset}"'     # hello — now it is in the environment
```

**Export is relevant when a launched program reads the variable itself**
(e.g., `sort` reading `LC_ALL`). It is irrelevant when the current shell
expands the variable before passing the result as an argument.

To set a variable for one command only, without exporting it globally:

```sh
LC_ALL=C sort names.txt
```

## `find -printf` — a minimal useful subset

The full format-string vocabulary is large. These five cover most inventory
tasks:

| Code | Meaning |
| --- | --- |
| `%P` | Path relative to the starting point |
| `%f` | Filename (basename) only |
| `%s` | Size in bytes |
| `%TY-%Tm-%Td` | Modification date as `YYYY-MM-DD` |
| `%u` | Owning user name |

### Prune unwanted subtrees rather than filtering their contents

```sh
find /data -type d -name .snapshots -prune -o -type f -printf '%P\t%s\n'
```

`-prune` prevents descent; `! -path '*/.snapshots/*'` descends and then
discards, which is slower and can produce errors on unreadable directories.

## Producing and consuming TSV

One header line, then one record per line, columns separated by a tab. Plain text: every Unix
tool reads it, git diffs it, and no quoting rules apply.

```
artist	title	plays
Low	Words	12
Can	Vitamin C	7
```

### Safe contract

That last point is also the limit: TSV is convenient when field values are known not to contain
tabs or newlines (numeric sizes, ISO dates, controlled path hierarchies). For arbitrary
filenames or user-supplied text, use NUL-delimited fields between producer and parser, or a
format with proper escaping.

### Look and slice

| Task | Command |
|---|---|
| Header / data only | `head -1 f.tsv` / `tail -n +2 f.tsv` |
| Columns 1 and 3 | `cut -f1,3 f.tsv` |
| View aligned | `column -t -s$'\t' f.tsv \| less -S` |
| Random sample | `tail -n +2 f.tsv \| shuf -n 5` |
| Count rows | `tail -n +2 f.tsv \| wc -l` |

### Example: remote inventory with checked output

```sh
#!/bin/sh
out=$HOME/inventories/music.tsv
tmp=$(mktemp "${out}.XXXXXX") || exit 1
trap 'rm -f -- "$tmp"' 0

{
    printf 'path\tbytes\tmodified\n' &&
    ssh -T user@host \
        "find /volume1/Music -type d -name @eaDir -prune -o \
         -type f -printf '%P\t%s\t%TY-%Tm-%Td\n'"
} > "$tmp" || exit 1

mv -f -- "$tmp" "$out"
```

Writing to a temporary file and renaming on success avoids truncating the
last good inventory when SSH fails. `-printf` is GNU find; BSD find (macOS)
lacks it, so the remote end here is a Linux box or a NAS.

### Summarise with `awk`

```sh
awk -F '\t' '
  NR == 1 { next }
  {
    n = split($1, p, "/")
    dir = n > 1 ? p[1] : "."
    count[dir]++
    bytes[dir] += $2
  }
  END {
    for (dir in count)
      printf "%s\t%d\t%.0f\n", dir, count[dir], bytes[dir]
  }
' inventory.tsv | sort -t "$(printf '\t')" -k3,3nr
```

This is **map** (extract the top-level directory), **group** (accumulate per
key), and **reduce** (count and sum), followed by an ordered output.

Always `-F'\t' -v OFS='\t'`; `NR>1` skips the header. Shorter forms:

```sh
awk -F'\t' 'NR>1 && $3 >= 10' f.tsv                        # filter rows by a column
awk -F'\t' 'NR>1 && $1 == "Low"' f.tsv                     # exact match on a column
awk -F'\t' 'NR>1 {s += $3} END {print s}' f.tsv            # sum
awk -F'\t' -v OFS='\t' 'NR>1 {n[$1] += $3} END {for (k in n) print k, n[k]}' f.tsv  # group
awk -F'\t' 'NR>1 && length($2) > 40' f.tsv                 # long titles
awk -F'\t' 'NF != 3 {print FILENAME": "FNR": "NF" fields"}' f.tsv  # check the shape
```

### Count, sort, filter by a list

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

### Anything harder: Python

```python
import csv, sys, unicodedata

with open("f.tsv", newline="", encoding="utf-8", errors="surrogateescape") as f:
    for row in csv.DictReader(f, delimiter="\t"):
        name = unicodedata.normalize("NFC", row["artist"])
```

Writing: `csv.writer(sys.stdout, delimiter="\t", lineterminator="\n")`.
Add `quoting=csv.QUOTE_NONE` (reading and writing) if fields may start with `"`.

### TSV pitfalls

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
- **BSD vs GNU**: macOS ships BSD `awk`, `sort`, `cut`, `join`, `column` and `grep` (these
  dotfiles put GNU `sed` first on PATH; `shuf` comes from Homebrew's coreutils); Linux has GNU
  throughout. The commands in this section run on both; `$'\t'` needs bash, zsh or ksh (in
  fish: `\t` unquoted).

## `sort | uniq -c` — group and count

```sh
sort | uniq -c | sort -nr
```

`uniq` only collapses **adjacent** identical lines, so `sort` must come first.
`-c` prefixes each group with its count. The final `sort -nr` ranks by
frequency. Reach for `awk` when the grouping key is a field within each line
rather than the whole line.

## `tee` — extracting a copy of a stream

```sh
producer | tee raw.txt | summarise
```

Useful when one wants both a snapshot and a live summary. Under normal
pipeline exit status rules, only the last command's status is visible.
Bash's `set -o pipefail` surfaces earlier failures; fish exposes
`$pipestatus`.

If two consumers must both succeed and their input is expensive to produce,
it may be clearer to finish and check the producer first, then run both
consumers against the saved file.

## SSH quoting

A fixed remote command string is straightforward. When quoting layers
multiply, it is a signal to separate code from data:

```sh
ssh host sh -s < local_script.sh
```

The script travels over stdin. Note that stdin is then not available as a
separate data channel inside the remote script. An alternative is to `scp`
the script and run it.

`ssh host "command"` causes the **remote** shell to parse the command string.
Local quotes protect local word splitting; they do not automatically preserve
argument boundaries on the remote side.

## Checking command substitution before acting

```sh
base=$(git merge-base -- "${FROM:-origin/main}" HEAD) || exit "$?"
exec git rebase -i "$@" -- "$base"
```

If the substitution fails and the result is unquoted and empty, the argument
disappears. The `||` after the assignment prevents the second command from
running with a missing or wrong argument. Always **quote the substitution**
and **check the producer's exit status** before passing the value to a
destructive command.

These dotfiles' `git ri` alias does the same with `--keep-base`
([recipes/git](../recipes/git/README.md#linear-history)). As a script, one may save this as
`git-rebase-in-place` on `PATH` to make it available as
`git rebase-in-place`. Git discovers executables named `git-*` automatically.

```sh
#!/bin/sh
base=$(git merge-base -- "${REBASE_FROM:-origin/main}" HEAD) || exit "$?"
exec git rebase -i "$@" -- "$base"
```

```sh
git rebase-in-place
git rebase-in-place --autosquash
REBASE_FROM=main git rebase-in-place
```

`"$@"` forwards each argument intact. `REBASE_FROM=main` sets the variable
for one invocation without exporting it.

## Filtering filenames by a test

A generalised form of `grep -L`: run a test per file, emit the names that
fail.

```sh
reject_files() (
    test_cmd=$1
    shift || exit 2

    for file do
        if "$test_cmd" "$file" >/dev/null; then
            continue
        else
            status=$?
            case $status in
                1) printf '%s\n' "$file" || exit $? ;;
                *) exit "$status" ;;
            esac
        fi
    done
)
```

```sh
has_pattern() { grep -q -e "$PATTERN" -- "$1"; }

PATTERN=foo reject_files has_pattern ./*.xml
```

The contract: `0` means the file passes (suppress it), `1` means it does not
(print it), anything else means an error (stop). The parenthesized body
keeps temporary variables local and makes `exit` safe.

## Git path exclusion

```sh
git diff -- . ':(exclude)vendor/**'
```

`--` separates options from pathspecs. `.` supplies the positive selection.
The quoted exclusion is interpreted by Git, not expanded by the shell.

## `jq` — structured queries on JSON

Where `awk` treats input as fields within lines, `jq` treats input as a
tree of objects, arrays, and values. It is the right tool when the data
already has nesting or mixed types that TSV cannot represent cleanly.

### When to reach for `jq` over `awk` or `grep`

- **API responses.** `curl -s https://api.example.com/items | jq '.results[]'`
  extracts an array's elements as separate JSON values, one per line. Parsing
  JSON with `grep` or `sed` is brittle; a single reordering of keys breaks it.
- **Configuration files.** Reading a value from `package.json`, `tsconfig.json`,
  or a Terraform state file without guessing about whitespace or key order.
- **Filtering and reshaping.** `jq` expressions compose: select fields, filter
  by predicates, group, and reduce — the same operations as in pipelines, but
  over tree-shaped data.

### A minimal useful vocabulary

```sh
# Extract a field
jq '.version' package.json

# Iterate an array, extract two fields as TSV
jq -r '.results[] | [.name, .size] | @tsv' response.json

# Filter by a predicate
jq '.items[] | select(.status == "active")' data.json

# Count elements
jq '.items | length' data.json

# Slurp multiple JSON values into one array (useful after line-per-object input)
jq -s '.' lines.jsonl
```

`-r` produces **raw output** (no JSON quotes around strings), which is
essential when feeding values into shell variables or TSV pipelines. Without
it, a string value arrives wrapped in double quotes.

### Bridging JSON and TSV

`@tsv` inside `jq` formats an array as a tab-separated line. Combined with
`-r`, this turns nested JSON into the flat records that `sort`, `awk`, and
`uniq -c` already know how to handle:

```sh
jq -r '.tracks[] | [.artist, .album, .title] | @tsv' library.json \
    | awk -F '\t' '{ count[$1]++ } END { for (a in count) print count[a], a }' \
    | sort -nr
```

The pipeline is: **map** (extract three fields per track), **flatten** to TSV,
**group** by artist, **reduce** (count), **order** by frequency.

### Modifying JSON in place

`jq` writes to stdout, not in place. The safe pattern mirrors the TSV
inventory approach:

```sh
tmp=$(mktemp) &&
    jq '.version = "2.0.0"' package.json > "$tmp" &&
    mv -- "$tmp" package.json
```

One may wrap this as a helper if the pattern recurs. `sponge` from
`moreutils` absorbs all input before writing, which allows
`jq '...' file | sponge file`, but the temp-file-and-rename approach is
more portable and survives interrupted writes.

## `yq` — the same idea for YAML (and TOML)

`yq` applies the `jq` filter language to YAML files. Several implementations
exist; the one by Mike Farah (`mikefarah/yq`) is widely packaged and uses a
`jq`-like but slightly different expression syntax. The `kislyuk/yq` wrapper
uses literal `jq` syntax by converting YAML to JSON under the hood.

### When to reach for `yq`

- **Reading CI/CD configuration.** Extracting a job name or image tag from a
  `.gitlab-ci.yml` or `docker-compose.yml` without manually counting
  indentation levels.
- **Kubernetes manifests.** Pulling a container image reference or resource
  limit from a deployment YAML.
- **Editing configuration safely.** Changing a value in a YAML file while
  preserving comments and structure (Mike Farah's `yq` handles this;
  round-tripping through JSON does not preserve comments).

### Examples (Mike Farah's `yq`)

```sh
# Read a nested value
yq '.services.web.image' docker-compose.yml

# Update a value in place
yq -i '.spec.replicas = 3' deployment.yaml

# Convert YAML to JSON (useful for piping into jq)
yq -o=json '.' config.yaml | jq '.settings'

# Merge two YAML files
yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
    base.yaml overrides.yaml
```

### Choosing between `jq` and `yq`

If the source is JSON, use `jq` directly. If the source is YAML and the
query is simple, use `yq`. For complex queries against YAML, converting
to JSON first and using `jq` can be more predictable, since `jq`'s
language is better documented and more widely known:

```sh
yq -o=json '.' config.yaml | jq '.deploy.targets[] | select(.env == "prod")'
```

Both tools fit the same building-block philosophy: they **select, map, filter,**
**and reshape** structured data, then emit it in a form that downstream tools
(or a human reader) can consume.

## Common pitfalls observed in practice

### `export` when no child process reads the variable

```sh
# Unnecessary — ext is only expanded by this same shell:
export ext=nes; ( for j in *.$ext; do ...; done )

# Sufficient — a plain assignment:
ext=nes; ( for j in *.$ext; do ...; done )
```

`export` places a variable in the **environment inherited by child processes**.
If the variable is only expanded by the shell that set it (including inside
a subshell started with parentheses, which inherits a copy), `export` adds
nothing. Reserve it for variables that a launched program reads, such as
`LC_ALL`, `EDITOR`, or a custom variable read by one's own scripts via
`${VAR:-default}`.

### Unquoted variables in filenames with spaces and parentheses

Game titles like `Final Fantasy IX (USA) (Disc 1) (v1.0)` will break
unquoted expansions. Any variable that holds a filename should be
double-quoted:

```sh
# Broken — word-splits on spaces, glob-expands parentheses:
echo $i
cp $look_in/$missing.png Imgs/Originals/

# Safe:
echo "$i"
cp "$look_in/$missing.png" Imgs/Originals/
```

Inside `[[ ... ]]` (Bash), the right-hand side of `==` is treated as a
pattern and need not be quoted, but the variable on the left still should
be: `[[ "$missing" == *AGA* ]]`.

### `for i in $(find ...)` breaks on whitespace

```sh
# Broken on paths containing spaces:
for DIR in $(find . -maxdepth 2 -type d); do echo "$DIR"; done

# Safe alternatives (read -d '' is Bash):
find . -maxdepth 2 -type d -print0 | while IFS= read -r -d '' DIR; do
    echo "$DIR"
done

# Or if the body is a single command:
find . -maxdepth 2 -type d -exec echo {} \;
```

If one controls the directory structure and can guarantee no whitespace,
the `$(find ...)` form is acceptable as a quick interactive query. For
scripts that must handle arbitrary names, use `-print0` and `read -d ''`.

### `[ ${#i} > 16 ]` — redirection inside `[ ]`

Inside single-bracket `[ ... ]`, `>` is **file redirection**, not a
comparison operator. This silently creates a file named `16`:

```sh
# Bug — creates a file called "16", always evaluates true:
if [ ${#i} > 16 ]; then echo "$i"; fi

# Correct — numeric comparison:
if [ ${#i} -gt 16 ]; then echo "$i"; fi

# Also correct — Bash double-bracket:
if [[ ${#i} -gt 16 ]]; then echo "$i"; fi
```

## Parameter expansion: a precision guide

Parameter expansion is used throughout these examples for extension
swapping. The removal operators (`%`, `%%`, `#`, `##`) are POSIX; the
substitution operator (`/`) is Bash. The subtle differences matter when filenames contain the
pattern more than once.

### Removal operators (anchored)

```sh
file="Final Fantasy IX (USA).cue"

${file%.*}       # "Final Fantasy IX (USA)"    — remove shortest match from end
${file%%.*}      # "Final Fantasy IX (USA)"    — remove longest match from end (same here)

file="archive.tar.gz"
${file%.*}       # "archive.tar"               — shortest from end
${file%%.*}      # "archive"                   — longest from end
```

`%` and `%%` are anchored to the **end**; `#` and `##` are anchored to the
**start**. These are the reliable operators for extension work.

### Substitution operator (unanchored)

```sh
file="Pitstop II (1984).jpg"

${file/jpg/png}      # "Pitstop II (1984).png"  — replaces first "jpg" anywhere
${file//jpg/png}     # same here, but replaces ALL occurrences
```

The `/` substitution is **not anchored** — it matches the first occurrence
of the literal string anywhere in the value. For an extension swap, this
works when "jpg" only appears in the extension. But consider:

```sh
file="jpgviewer-manual.jpg"
${file/jpg/png}      # "pngviewer-manual.jpg"  — wrong! Matched the first "jpg"
${file%.jpg}.png     # "jpgviewer-manual.png"  — correct, anchored to end
```

**Rule of thumb:** use `${var%.*}.newext` for extension replacement, and
`${var/old/new}` only for substitutions where the position does not matter
or the pattern is known to be unambiguous.

## Recognising when a one-liner wants to become a function

### The repeated extension loop

This pattern appeared in the history once per console system, changing
only the extension:

```sh
export ext=nes; ( for j in *.$ext; do if [ ! -f "Imgs/${j/$ext}png" ]; then
    echo "${j/.$ext}"; fi; done) | tee missing_imgs.txt
```

The natural refactoring is a function (or script) parameterised by extension:

```sh
missing_imgs() (
    ext=$1
    for rom in *."$ext"; do
        base=${rom%."$ext"}
        if [ ! -f "Imgs/${base}.png" ]; then
            printf '%s\n' "$base"
        fi
    done
)
```

```sh
missing_imgs nes | tee missing_imgs.txt
```

The multi-system version then becomes a loop over `system/ext` pairs:

```sh
for pair in GB/gb GBA/gba GBC/gbc FC/nes SFC/smc AMIGA/lha; do
    system=${pair%%/*}
    ext=${pair##*/}
    printf '%s:\n' "$system"
    ( cd "$system" && missing_imgs "$ext" | tee missing_imgs.txt )
done
```

`${pair%%/*}` takes everything before the first `/`; `${pair##*/}` takes
everything after. No `cut`, no `echo ... | cut`. This pair is worth
memorising alongside `${file%.*}` for extension removal.

### The image-matching monster

The longest one-liner in the history fuzzy-matched downloaded thumbnails
against ROM filenames across platforms. It used `export` for every
intermediate variable, spawned subshells to `cd` into relative paths,
counted matches by piping `echo` into `wc`, and routed results to three
different output files.

This is a signal that the task has outgrown inline shell. Extracting it
into a script would allow:

- Named variables instead of a single unreadable line.
- Proper quoting of game titles with spaces and parentheses.
- A `case` or function for the match-count logic.
- Rerunning after fixing one part without re-executing the whole chain.

There is no shame in a 30-line script. The one-liner habit is valuable for
exploration; the script is for the operation one intends to repeat or trust.

## `tee /dev/stderr | pbcopy` — see and capture

```sh
command | tee /dev/stderr | pbcopy
```

`tee /dev/stderr` duplicates stdout to the terminal (via stderr, which is
not captured by the pipe), while the original stdout flows into `pbcopy`
(or `xclip -selection clipboard` on Linux). This lets one both read the
output and have it on the clipboard. A useful interactive idiom.

On fish, the same pipeline works unchanged. `pbcopy` is macOS-specific;
on Linux one may alias it to `xclip -selection clipboard` or
`xsel --clipboard`.

## `sed` with alternate delimiters

When the search or replacement string contains `/`, the standard `s/old/new/`
becomes unreadable. Any character may serve as the delimiter:

```sh
sed "sx$PROJECT_ROOT/src/xx"
```

Here `x` is the delimiter, so `/` in the variable needs no escaping. Common
choices are `x`, `|`, `#`, or `,`. Pick whichever does not appear in the
data. The same applies to the address form: `\xpatternx` instead of
`/pattern/`.

## SSH quoting: real-world friction

That shell history shows many attempts to run commands on a host with a path
containing a space (`/mnt/SWITCH SD/...`). The core difficulty:

```sh
# Local shell removes the outer quotes, sends one string to SSH.
# The REMOTE shell then word-splits that string.
ssh host "cd '/mnt/SWITCH SD/...'; pwd"
```

The remote shell sees `cd '/mnt/SWITCH SD/...'; pwd` and parses the
single quotes. That works. But adding more escaping layers
(e.g., `SWITCH\ SD` inside double quotes) quickly becomes fragile.

**Preferred strategies:**

1. **Fixed remote command with single-quoted inner paths:**

```sh
ssh -t host "cd '/mnt/SWITCH SD/whd/LHA'; find . -maxdepth 1 -iname '*.lha'"
```

2. **Send a script on stdin** when the command grows:

```sh
ssh host sh -s <<'EOF'
cd "/mnt/SWITCH SD/whd/LHA" || exit 1
find . -maxdepth 1 -iname '*.lha' | sort
EOF
```

The `<<'EOF'` (quoted heredoc) prevents the **local** shell from
expanding variables and escapes; the remote `sh` sees the literal
script.

3. **Use** `-t` **only when an interactive terminal is needed** (e.g., for
   `sudo` prompting). For non-interactive commands, `-T` (or no flag)
   avoids carriage-return injection in the output. Several history entries
   use `-t` for `find | sort`, which may insert `\r` into the captured
   filenames.

The `xmlstarlet` examples in the history illustrate the same problem with
XPath expressions containing quotes. A heredoc script sidesteps the issue
entirely.

## Bulk file conversion: the `chdman` / `magick` pattern

A recurring shape in the history:

```sh
for file in *.cue; do
    chdman createcd -i "$file" -o "${file%.*}.chd" &&
        rm -- "$file" "${file%.*}"*.bin
done
```

This is **map** (convert each file) with a **conditional cleanup** (delete
source only on success). Two notes:

- **Glob the cleanup carefully.** `"${file%.*}"*.bin` without quotes around
  the `*` lets the shell expand it, which is the intent here — it matches
  multi-track `.bin` files. But if the glob matches nothing (no `.bin`
  files), Bash passes the literal `*.bin` string to `rm`, which fails
  harmlessly. Setting `shopt -s failglob` would make that an error instead.

- **Dry-run first.** Replacing `rm` with `echo rm` and reviewing the
  output before committing is cheap insurance for destructive bulk
  operations.

For the `magick` (ImageMagick) thumbnail pipeline:

```sh
for img in *.png; do
    if [ ! -f "../$img" ]; then
        magick "$img" -gravity center -background none -extent '4:3#' "../$img"
    fi
done
```

The `if [ ! -f ... ]` guard makes the operation **idempotent** — safe to
rerun without redoing work. This is a good habit for any bulk transform.

## Kubernetes and cloud CLI patterns

Several entries in that history query Kubernetes with `kubectl` using `-o jsonpath`
or `-o custom-columns`, then loop over the results. The same principles
apply:

- **Quote variables** even when they look like hostname slugs — a label
  value might contain unexpected characters.
- `kubectl get ... -o jsonpath='{range ...}'` is the Kubernetes
  equivalent of `find -printf`: it selects and formats fields in one pass.
  For complex filtering, piping through `jq` after `-o json` is often
  clearer than long `jsonpath` expressions with `?(@.metadata...)`.
- `tee /dev/stderr | pbcopy` appears frequently after `kubectl`
  queries — a valid pattern for capturing cluster state while reading it.

## Portable habits across Bash and fish

- Keep **reusable workflows in executable** `#!/bin/sh` **scripts** on `PATH`.
  The shebang selects the interpreter; the calling shell does not matter.
- Keep **interactive conveniences** (aliases, abbreviations, prompt tweaks)
  in the shell actually used at the prompt.
- Do not translate working `sh` scripts into fish syntax just to match the
  login shell.
- When a helper outgrows a one-liner, give it a name because it captures a
  **decision worth reusing**, not merely because the syntax is long.