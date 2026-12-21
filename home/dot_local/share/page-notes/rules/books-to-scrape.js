// Page Notes rule: books-to-scrape, the worked example. Paste page-notes.js first, then this.
// Terms: books.toscrape.com is a fictional bookstore made for scraping practice.
// Open a shelf, then:
//
//   window.notes = pageNotes.use("books-to-scrape")
//   notes.capture("shelf")      // one slot per page; capturing a slot again replaces it
//   notes.exportCsv()
((pageNotes) => {
  "use strict";
  const { clean } = pageNotes;
  const stars = ["One", "Two", "Three", "Four", "Five"];

  pageNotes.rule("books-to-scrape", {
    filename: "book-shelf.csv",
    columns: ["shelf", "title", "price_gbp", "stars", "availability", "product_url"],
    key: (row) => row.product_url,

    read(doc) {
      if (doc.location.hostname !== "books.toscrape.com") {
        throw new Error("This rule is for books.toscrape.com.");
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
  });
})(window.pageNotes);
