# Chagres Initiative — Activity Timeline

The standalone page served at **https://updates.chagresinitiative.org**, linked from
the "Activity Timeline" button on the main site (chagresinitiative.org).

Plain HTML/CSS/JS — no build step, no framework, no npm. Open `index.html` in a
browser to preview it exactly as it will appear live.

```
index.html   layout, styling, and the render script
data.js      ALL the content — this is the only file you normally edit
images/      palms.jpg (side margins), seal.png (header), favicon.png
CNAME        tells GitHub Pages this repo answers on updates.chagresinitiative.org
.nojekyll    stops GitHub from running the files through Jekyll
```

## Adding a new entry

Open `data.js`. Find the season you want (`id: "2026"`), and copy an existing
block to the **top** of that season's `entries` array — entries run newest first.

```js
{
  date:  { en: "September 3, 2026", es: "3 de septiembre de 2026" },
  title: { en: "English headline",  es: "Titular en español" },
  inst:  { en: "Institution; Institution", es: "Institución; Institución" },
  people:{ en: "Participants",      es: "Participantes" },
  points: [
    { en: "First detail bullet",  es: "Primer punto de detalle" },
    { en: "Second detail bullet", es: "Segundo punto de detalle" }
  ]
},
```

Rules of thumb:

- Every text field needs both `en` and `es`. The language toggle swaps between them.
- `inst` and `people` are optional — delete the whole line if an entry has neither.
- `points` can be an empty array: `points: []`.
- Watch the commas. Every entry ends with `},` except the last one in the array.
- Curly quotes (`“ ”`) are fine. A straight apostrophe inside a double-quoted
  string is fine too. If you need a double quote inside the text, write `\"`.

Adding a whole new season: copy an entire season object (from `{ id: ...` to its
closing `}`) and put it at the top of `TIMELINE`. The jump-nav links build
themselves from whatever seasons exist.

To sanity-check your edit before pushing, open `index.html` in a browser. If the
page comes up blank, there's a syntax error in `data.js` — the browser console
(Cmd+Option+J in Chrome) will name the line.

## Deploying

GitHub Pages serves the repo root of the `main` branch. Push and it's live in
about a minute:

```sh
git add -A
git commit -m "Add September 3 entry"
git push
```

## One-time setup (already done, recorded here for reference)

1. **Repo** — `capmcl09-arch/chagres-updates`, public.
2. **Pages** — Settings → Pages → Source: *Deploy from a branch*, Branch: `main`, folder: `/ (root)`.
3. **Custom domain** — Settings → Pages → Custom domain: `updates.chagresinitiative.org`, then check *Enforce HTTPS* once the certificate is issued.
4. **DNS** — at the registrar holding chagresinitiative.org, add:

   | Type  | Name      | Value                      |
   |-------|-----------|----------------------------|
   | CNAME | `updates` | `capmcl09-arch.github.io.` |

   The apex record for chagresinitiative.org stays exactly as it is — this only
   adds the `updates` subdomain. Propagation is usually minutes, occasionally
   up to an hour, and GitHub's HTTPS certificate is issued after that.

## Notes

- Language preference is remembered in the browser (`localStorage`), and first-time
  visitors with a Spanish-language browser land on Spanish automatically.
- The palm side margins hide below 900px so phones get a clean single column.
- Printing (or Save as PDF) expands every entry automatically and switches to a
  light, ink-friendly layout.
- Fonts are Playfair Display + Source Sans 3, loaded from Google Fonts. If that
  ever fails the page falls back to Georgia and the system sans — nothing breaks.

Content source: `Source_Activities.docx`, prepared August 2026.
