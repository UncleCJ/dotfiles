# Sidanteckningar

Ett gemensamt konsolskript för att spara strukturerade uppgifter från en vy du har öppnat. **Du navigerar; regeln avgör vad som läses och om detaljvyer i den aktuella listan behöver öppnas och stängas**. En vanlig lista kräver ett kommando per sida. En lista med en dialogruta per post kan köras i en omgång.


## Installera och kör

1. Öppna webbplatsen och utvecklarverktygens Console. Klistra in JavaScript-koden nedan. I Chrome och Edge kan du också spara den under **Sources → Snippets**. Det är vanlig JavaScript; inget byggsteg behövs.
1. Kör `pageNotes.recipes()` för att se vilka regler som finns. Välj en med `window.notes = pageNotes.use("catalogue")` och byt ut "catalogue" mot rätt regelnamn. Varje `use(...)` startar en ny session, så exportera innan du ersätter en session du vill behålla.
1. För en vanlig lista: kör `notes.capture(1)`. Byt sida själv, vänta tills den har laddats och kör `notes.capture(2)`. Om regeln har ett kommando för att gå igenom listan automatiskt står det i regelblocket.
1. Kör `notes.exportCsv()` när du är klar. En fullständig omladdning av sidan rensar sessionen, så exportera före sidbytet om Nästa laddar om sidan.

**En plats, eller slot, är ett namn på en ögonblicksbild**. Om du sparar på samma plats igen ersätts de tidigare raderna. Om läsningen misslyckas eller inte hittar några rader lämnas den gamla bilden orörd. Regeln kan också ange en stabil radnyckel för att ta bort dubbletter mellan bilder. Vid samma nyckel behålls raden från den plats som sparades först.

Skriptet gör inga egna nätverksanrop. Använd det där insamling och vidareanvändning är tillåten, och hantera exporterade personuppgifter varsamt. CSV-filen använder UTF-8 med BOM och CRLF-radbrytningar. Text som kan tolkas som en kalkylbladsformel får en inledande apostrof, som syns i en vanlig textläsare. Koden använder vanliga webb-API:er men är inte testad mot de skarpa webbplatserna eller i alla tre webbläsarna.


## Ett skript

```js
(() => {
  "use strict";

  const recipes = Object.create(null);
  const clean = (value) => String(value ?? "")
    .replace(/[\u200E\u200F\u00A0]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
  const lines = (el) =>
    (el?.innerText ?? "").split(/\r?\n/).map(clean).filter(Boolean);

  function csvCell(value) {
    let text = String(value ?? "");
    if (typeof value === "string" && /^(?:[\t\r\n]|\s*[=+\-@])/u.test(text)) {
      text = "'" + text;
    }
    return `"${text.replace(/"/g, '""')}"`;
  }
  
  function create(recipe) {
    const snapshots = new Map();

    function collect() {
      const rows = [];
      const seen = new Set();
      for (const snapshot of snapshots.values()) {
        for (const row of snapshot) {
          const id = recipe.key?.(row);
          if (id != null && id !== "") {
            if (seen.has(id)) continue;
            seen.add(id);
          }
          rows.push(row);
        }
      }
      return rows;
    }

    const api = {
      capture(slot, context = {}) {
        const label = String(slot ?? "").trim();
        if (!label) throw new Error("Give this capture a slot name.");
        const rows = recipe.read(document, label, context);
        if (!Array.isArray(rows) || !rows.length) {
          throw new Error("No rows found; previous captures are unchanged.");
        }
        snapshots.set(label, rows);
        return { slot: label, captured: rows.length, total: collect().length };
      },

      exportCsv() {
        const rows = collect();
        if (!rows.length) {
          console.warn("Nothing to export.");
          return;
        }
        const csv = [
          recipe.columns.map(csvCell).join(","),
          ...rows.map((row) => recipe.columns.map((name) => csvCell(row[name])).join(",")),
        ].join("\r\n");

        const url = URL.createObjectURL(new Blob(
          ["\uFEFF", csv], { type: "text/csv;charset=utf-8;" }
        ));
        const link = document.createElement("a");
        link.href = url;
        link.download = recipe.filename;
        document.body.appendChild(link);
        link.click();
        link.remove();
        setTimeout(() => URL.revokeObjectURL(url), 30_000);
        return { exported: rows.length };
      },

      clear() {
        snapshots.clear();
      },
    };

    return Object.assign(api, recipe.commands?.(api));
  }

  // ===== RECIPE BEGIN: books-to-scrape =====
  // Öppna först en hylla på https://books.toscrape.com/.
  //
  //   window.notes = pageNotes.use("books-to-scrape")
  //   notes.capture("shelf")
  //   notes.exportCsv()
  {
    const stars = ["One", "Two", "Three", "Four", "Five"];

    recipes["books-to-scrape"] = {
      filename: "book-shelf.csv",
      columns: ["shelf", "title", "price_gbp", "stars", "availability", "product_url"],
      key: (row) => row.product_url,

      read(doc) {
        if (doc.location.hostname !== "books.toscrape.com") {
          throw new Error("This recipe is for books.toscrape.com.");
        }

        const shelf = clean(doc.querySelector(".page-header h1")?.innerText);
        return [...doc.querySelectorAll("article.product_pod")].map((card) => {
          const link = card.querySelector("h3 a[href]");
          const title = clean(link?.getAttribute("title") || link?.innerText);
          if (!link || !title) {
            throw new Error("A book card has no title or product link.");
          }

          const price = clean(card.querySelector(".price_color")?.innerText);
          const priceMatch = /^£\s*(\d+\.\d{2})$/.exec(price);
          const rating = card.querySelector(".star-rating");
          const starIndex = stars.findIndex((label) => rating?.classList.contains(label));

          return {
            shelf,
            title,
            price_gbp: priceMatch ? Number(priceMatch[1]) : "",
            stars: starIndex >= 0 ? starIndex + 1 : "",
            availability: clean(card.querySelector(".availability")?.innerText),
            product_url: link.href,
          };
        });
      },
    };
  }
  // ===== RECIPE END: books-to-scrape =====


  // ===== RECIPE BEGIN: myheritage =====
  // Svensk matchningslista. Använd sidnumret som visas i gränssnittet.
  //     Klicka själv på Nästa. Jämför värdena för ett kort innan du fortsätter.
  //
  //   window.notes = pageNotes.use("myheritage")
  //   notes.capture(1)
  {
    const noise = new Set([
      "Lägg till etiketter", "DNA-matchningskvalitet?",
      "Granska DNA-matchning", "Visa släktträd",
    ]);
    const relationships = new Set(["Sannolikt släktskap", "Uppskattat släktskap"]);

    recipes.myheritage = {
      filename: "myheritage-matches.csv",
      columns: [
        "page", "match_id", "name", "age", "location", "managed_by",
        "relationship_type", "relationship", "shared_percent", "shared_cm",
        "shared_segments", "largest_segment", "notes",
      ],
      key: (row) => row.match_id,

      read(doc, slot) {
        if (!/^[1-9]\d*$/.test(slot)) throw new Error("Use the current UI page number.");
        const cards = [...doc.querySelectorAll('[data-automations="card"]')]
          .filter((card) => card.getClientRects().length);

        return cards.map((card) => {
          const text = lines(card).filter((line) => !noise.has(line));
          const input = card.querySelector('input[name^="select_match_"]');
          const name = clean(card.querySelector(".profile_name")?.innerText);
          if (!name) throw new Error("A card has no profile name. Is the page loaded?");

          const prefixed = (prefix) =>
            text.find((line) => line.startsWith(prefix)) ?? "";
          const before = (label) => {
            const index = text.indexOf(label);
            return index > 0 ? text[index - 1] : "";
          };

          const rel = text.findIndex((line) => relationships.has(line));
          const largest = text.indexOf("Största segment");
          const shared = before("Gemensamt DNA");
          const parts = shared.match(/([\d.,]+\s*%)\s*\(([\d\s.,]+\s*cM)\)/i);

          return {
            page: Number(slot),
            match_id: (input?.name ?? "").replace(/^select_match_/, ""),
            name,
            age: prefixed("Ålder:").slice("Ålder:".length).trim(),
            location: prefixed("Från:").slice("Från:".length).trim(),
            managed_by: prefixed("DNA hanteras av"),
            relationship_type: rel >= 0 ? text[rel] : "",
            relationship: rel >= 0 ? (text[rel + 1] ?? "") : "",
            shared_percent: parts ? clean(parts[1]) : shared,
            shared_cm: parts ? clean(parts[2]) : "",
            shared_segments: before("Gemensamma segment"),
            largest_segment: before("Största segment"),
            notes: largest >= 0 ? text.slice(largest + 1).join(" | ") : "",
          };
        });
      },
    };
  }
  // ===== RECIPE END: myheritage =====


  // ===== RECIPE BEGIN: lakemedelskollen =====
  // Välj lista och period själv; använd Visa fler vid behov.
  //     Börja med alla kort stängda och utan öppen dialogruta.
  //     Kontrollera två kort först. start räknas från 1 i aktuell listordning.
  //
  //   window.notes = pageNotes.use("lakemedelskollen")
  //   await notes.batch({ status: "Utgångna recept", count: 2 })
  //   await notes.batch({ status: "Utgångna recept", start: 3 })
  //
  // Kör ett separat konsolkommando för att stanna efter pågående kort:
  //   notes.stop()
  //
  // För en manuell kontroll, öppna ett kort och dess uttagsdialog,
  //     fäll ut mängduppgifterna och spara på samma plats:
  //   notes.capture("expired-03", { status: "Utgångna recept" })
  //
  // Receptdatum behåller sin gamla betydelse: första träffen bland
  //     datumetiketterna för utfärdande eller giltighet, inte alltid utfärdandedatum.
  {
    const prefixes = new Map([
      ["Aktuella recept", "current"], ["Utgångna recept", "expired"],
    ]);
    const pickup = "Du hämtade ut:";
    const quantity = "Mängden du fick:";
    const packages = "Antal förpackningar du fick:";
    const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

    async function waitFor(test, message, timeout = 5000) {
      const deadline = performance.now() + timeout;
      do {
        const result = test();
        if (result) return result;
        await sleep(100);
      } while (performance.now() < deadline);
      throw new Error(message);
    }

    const visible = (el) =>
      el.getClientRects().length > 0 && getComputedStyle(el).visibility === "visible";
    const expanded = (el) => el.getAttribute("aria-expanded") === "true";
    const headers = (doc) =>
      [...doc.querySelectorAll("button[aria-expanded][aria-label]")]
        .filter((el) => !el.closest("dialog") && visible(el) && lines(el).length >= 2);
    const dialogs = (doc) => [...doc.querySelectorAll("dialog[open]")];

    function panelFor(doc, header) {
      const id = header.getAttribute("aria-controls");
      return (id && doc.getElementById(id))
        || header.closest('.v-expansion-panel, [class*="expansion"], [class*="recept"]')
        || header.parentElement;
    }

    function assertMatchingDialog(dialog, header) {
      const [substance] = lines(header);
      if (!substance || !lines(dialog).some((line) => line.includes(substance))) {
        throw new Error("The dialog text does not match the expanded prescription.");
      }
    }

    recipes.lakemedelskollen = {
      filename: "lakemedelskollen-uttag.csv",
      columns: [
        "Status", "Substans", "Förskrivet", "Receptdatum",
        "Datum", "Uthämtat", "Mängd", "Förpackningar",
      ],

      read(doc, _slot, { status }) {
        if (!prefixes.has(status)) throw new Error("Specify the list status.");
        const open = dialogs(doc);
        const cards = headers(doc).filter(expanded);
        if (open.length !== 1 || cards.length !== 1) {
          throw new Error("Open exactly one prescription and one pickup dialog.");
        }
        const [dialog] = open;
        const [header] = cards;
        assertMatchingDialog(dialog, header);

        const [substance, prescribed] = lines(header);
        const rxDate = (panelFor(doc, header)?.innerText ?? "").match(
          /(?:Datum för utfärdande|Gäller till och med|Gick ut|Utgånget):[ \t]*([^\r\n]+)/i
        )?.[1].trim() ?? "";

        const text = lines(dialog);
        const starts = text.flatMap((line, index) => line.startsWith(pickup) ? [index] : []);
        return starts.map((index, n) => {
          // Exclude the date immediately before the next pickup.
          const end = n + 1 < starts.length ? starts[n + 1] - 1 : text.length;
          const details = text.slice(index + 1, end);
          const value = (prefix) =>
            details.find((line) => line.startsWith(prefix))?.slice(prefix.length).trim() ?? "";

          return {
            Status: status,
            Substans: substance,
            Förskrivet: prescribed,
            Receptdatum: rxDate,
            Datum: text[index - 1] ?? "",
            Uthämtat: text[index].slice(pickup.length).trim(),
            "Mängd": value(quantity),
            "Förpackningar": value(packages),
          };
        });
      },

      commands(api) {
        let running = false;
        let stopRequested = false;

        async function captureOne(header, slot, status) {
          let dialog;

          try {
            header.scrollIntoView({ block: "center" });
            header.click();
            await waitFor(() => expanded(header), "Prescription did not expand.");

            const button = await waitFor(() =>
              [...(panelFor(document, header)?.querySelectorAll("button, a") ?? [])]
                .find((el) =>
                  !el.closest("dialog") && visible(el) && !el.disabled &&
                  clean(el.textContent).includes("Uthämtat på receptet")
                ),
              "No pickup button found."
            );
            button.click();

            dialog = await waitFor(() => {
              const open = dialogs(document);
              if (open.length > 1) throw new Error("More than one dialog opened.");
              return open[0];
            }, "Pickup dialog did not open.");

            await waitFor(() =>
              dialog.open &&
              ![...dialog.querySelectorAll('.v-card__loader--active, [role="progressbar"]')]
                .some(visible) &&
              lines(dialog).some((line) => line.startsWith(pickup)),
              "No pickups became visible. Check for an empty history or a changed view."
            );
            assertMatchingDialog(dialog, header);

            for (const toggle of dialog.querySelectorAll('button, [role="button"]')) {
              if (!visible(toggle) || expanded(toggle) ||
                  !clean(toggle.textContent).includes(quantity)) continue;
              const hasState = toggle.hasAttribute("aria-expanded");
              toggle.click();
              if (hasState) {
                await waitFor(() => expanded(toggle), "Quantity details did not expand.");
              } else {
                await sleep(200);
              }
            }

            return api.capture(slot, { status });
          } finally {
            if (dialog?.open) {
              const close = [...dialog.querySelectorAll("button")].find((el) =>
                visible(el) &&
                (el.matches(".close-wrapper button") || clean(el.textContent) === "Stäng")
              );
              if (!close) throw new Error("Close the pickup dialog manually.");
              close.click();
              await waitFor(() => !dialog.open, "Pickup dialog did not close.");
            }
            if (header.isConnected && expanded(header) && !dialogs(document).length) {
              header.click();
              await waitFor(() => !expanded(header), "Prescription did not collapse.");
            }
          }
        }

        return {
          stop() {
            stopRequested = true;
          },

          async batch({ status, start = 1, count } = {}) {
            if (running) throw new Error("A batch is already running.");
            const prefix = prefixes.get(status);
            if (!prefix) throw new Error("Specify the list status.");
            if (!Number.isInteger(start) || start < 1 ||
                (count !== undefined && (!Number.isInteger(count) || count < 1))) {
              throw new Error("start and count must be positive integers.");
            }

            const initial = headers(document);
            if (start > initial.length) throw new Error("No rendered card at that position.");
            const end = count === undefined
              ? initial.length : Math.min(initial.length, start + count - 1);

            running = true;
            stopRequested = false;
            let position = start;

            try {
              while (position <= end && !stopRequested) {
                const current = headers(document);
                if (current.length !== initial.length || current.some((el, i) => el !== initial[i])) {
                  throw new Error("The card list changed during the batch.");
                }
                if (dialogs(document).length || current.some(expanded)) {
                  throw new Error("Close the dialog and collapse all prescriptions first.");
                }

                const slot = `${prefix}-${String(position).padStart(2, "0")}`;
                const result = await captureOne(initial[position - 1], slot, status);
                console.log(`Card ${position}/${end}: ${result.captured} pickup row(s).`);
                position++;
              }

              return { processed: position - start, next: position <= end ? position : null };
            } catch (error) {
              throw new Error(`Stopped at card ${position}: ${error.message} Captured rows are retained.`);
            } finally {
              running = false;
            }
          },
        };
      },
    };
  }
  // ===== RECIPE END: lakemedelskollen =====


  window.pageNotes = {
    recipes: () => Object.keys(recipes),
    use(id) {
      const recipe = recipes[id];
      if (!recipe) throw new Error(`Unknown recipe: ${id}`);
      return create(recipe);
    },
  };
})();
```


## Kontroll och fortsättning

Håll fliken synlig och låt gränssnittet vara medan en omgång körs. Om skriptet stannar på kort 17, kontrollera kortet och försök igen med start: 17 utan att ändra listordningen. Om du har kontrollerat att kortet saknar uttag kan du fortsätta med start: 18. Kontrollera minst ett kort med flera uttag och förpackningsuppgifter: en kontroll kan ange att den är utfälld innan texten finns på plats. Om det händer, lägg väntan på den färdiga texten i regeln, inte i det gemensamma skriptet.