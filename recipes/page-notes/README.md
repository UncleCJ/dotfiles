# Page Notes

A browser-console snippet that records structured rows from a page you have open and saves them
as CSV. You navigate; a **rule** decides what to read on the page, and whether to open and close
details within it. The core knows no site; each rule knows one.

| File | What it is |
| --- | --- |
| `home/dot_local/share/page-notes/page-notes.js` | the core: sessions, slots, CSV export |
| `home/dot_local/share/page-notes/rules/books-to-scrape.js` | the worked example, for a site made for practising |

chezmoi installs them in `~/.local/share/page-notes/` on macOS and Linux, so
`pbcopy < ~/.local/share/page-notes/page-notes.js` puts the core on the clipboard (on Windows,
where `.local` is left out, `Get-Content -Raw FILE | Set-Clipboard` from the checkout). Other projects keep their own rules
beside the data they feed, and point here for the core.

## Install and run

1. Open the site and its DevTools Console. Paste `page-notes.js`, then the rule. In Chrome or
   Edge you can save both under Sources → Snippets. Plain JavaScript; no build step.
2. `pageNotes.rules()` lists the installed rules. Start a session with
   `window.notes = pageNotes.use("books-to-scrape")`. Each `use(...)` starts a new session, so
   export before replacing one you want to keep.
3. For a plain list, `notes.capture(1)`. Go to the next page yourself, wait for it to load, then
   `notes.capture(2)`. A rule with a batch command documents it at its top.
4. `notes.exportCsv()` when done. A full page reload clears the session, so export before
   navigating if Next reloads the page.

A **slot** names a snapshot. Capturing the same slot again replaces its rows rather than
appending duplicates. A capture that throws or finds no rows leaves the old snapshot alone. A
rule can give a stable row key; when keys collide across slots, the first stored slot wins.

## Terms

- A rule reads only what the page already shows you, in your own browser and login. The
  snippet makes no network requests of its own.
- Batch commands go at a human pace: a pause of a few seconds between pages or items, a
  `stop()`, a few pages at a time.
- Nothing gets past a gate: no getting around captchas, blocks, rate limits or bot checks, no
  faked identity, no shared logins. A closed door is a question for the site, not a puzzle.
- Use it only where collecting and reusing the data is permitted, and treat exported personal
  data as sensitive. Each rule's header says whose data it reads and on what footing.

## The CSV

UTF-8 with a BOM and CRLF line endings. Text that looks like a formula gets a leading apostrophe
for spreadsheet safety; plain-text CSV readers will see it.

## Writing a rule

A rule file is pasted after the core and installs itself with `pageNotes.rule(id, rule)`:

```javascript
((pageNotes) => {
  "use strict";
  const { clean, lines } = pageNotes;   // whitespace-tidied text; an element's non-empty lines

  pageNotes.rule("my-site", {
    filename: "my-site.csv",
    columns: ["title", "price"],       // the CSV's header, in order
    key: (row) => row.title,           // optional: deduplicates rows across slots

    // Read the current page; return one object per row, keyed by column name.
    // Throw when the page is not what the rule expects, rather than return half a row.
    read(doc, slot, context) {
      return [...doc.querySelectorAll(".item")].map((item) => ({
        title: clean(item.querySelector("h2")?.innerText),
        price: clean(item.querySelector(".price")?.innerText),
      }));
    },

    // Optional: extra commands on the session, such as a batch that opens each item's dialog
    commands: (api) => ({}),
  });
})(window.pageNotes);
```

- Find fields by structure and by the labels the site shows. Labels follow the site's language,
  so a rule may need one set per language, or say which it expects.
- Keep values as the page shows them, or convert in the rule. Either way, say which in the
  rule's header, since a reader of the CSV depends on it.
- Start the header with whose data the rule reads and on what footing (your own record; a site
  made for practice; other people's profiles shown to you as a member, and under which terms).
- Pacing belongs in the rule's batch command, not the core: a pause of a few seconds between
  pages or items, a `stop()`, and a `start` to resume from.
- A rule that clicks (opens a card, waits for a dialog) should check that what opened belongs to
  the item it clicked, and stop with the item's position so a batch can resume there.

## Checking and resuming

In a batch, keep the tab visible and leave the controls alone. If it stops on item 17, inspect
that item and retry from 17 without changing the list order; once you have confirmed it has
nothing to record, resume at 18. Check one item with the most detail by hand first: a control can
report itself expanded before its text arrives, and the wait for that belongs in the rule, not
in the core.

The code uses standard browser APIs; it has not been tested in every browser.
