# Chagres Initiative — Activity Timeline

The standalone Flutter web app served at **https://updates.chagresinitiative.org**,
linked from the "View the Activity Timeline" button on the main site.

Separate repo from the main site because GitHub Pages allows only one custom
domain per repository — chagresinitiative.org already owns the CNAME there.

```
lib/main.dart           layout, theme, responsive behaviour
lib/timeline_data.dart  ALL the content — this is the only file you normally edit
assets/images/          palms.jpg (side margins), seal.png (masthead)
web/CNAME               tells GitHub Pages to answer on updates.chagresinitiative.org
web/index.html          page shell, meta tags, the "Chagres Initiative" boot text
deploy.sh               builds and stages into docs/
docs/                   the built site — this is what GitHub Pages serves
```

## Opening it in VS Code

```sh
cd ~/Desktop/updates_chagres_flutter
code .
./setup.sh
```

`setup.sh` fetches packages, analyzes, runs the tests, and builds into `docs/`.
It then prints the GitHub/DNS steps that need your login.

Once that has run, VS Code is wired up:

- **F5** → "Timeline — Chrome (hot reload)". Edit `timeline_data.dart`, save,
  and the page updates without a reload.
- The run-configuration dropdown also has a **release build** (what actually
  ships) and a **phone-sized window** for checking the mobile layout.
- **Cmd+Shift+B** → builds into `docs/`.
- **Cmd+Shift+P → Run Test Task** → `flutter analyze`.
- There is also a "build, commit and push" task that prompts for a commit
  message and does all three.

If VS Code prompts to install the recommended extensions, say yes — they are
just Dart and Flutter.

## Adding a new entry

Open `lib/timeline_data.dart`. Copy an existing `TimelineEntry` block to the
**top** of the season's `entries` list — entries run newest first.

```dart
TimelineEntry(
  date: Bi('September 3, 2026', '3 de septiembre de 2026'),
  title: Bi('English headline', 'Titular en español'),
  institutions: Bi('Institution; Institution', 'Institución; Institución'),
  participants: Bi('Participants', 'Participantes'),
  points: <Bi>[
    Bi('First detail bullet', 'Primer punto de detalle'),
    Bi('Second detail bullet', 'Segundo punto de detalle'),
  ],
),
```

- `Bi(english, spanish)` — every string needs both. The toggle swaps them.
- `institutions` and `participants` are optional; delete the whole line if an
  entry has neither.
- `points` may be omitted entirely, or `points: <Bi>[]`.
- Apostrophes inside a string must be escaped: `'the community\'s map'`.
- Watch the commas — every entry ends with `),`.

Adding a whole season: copy a `TimelineSeason(...)` block to the top of
`kTimeline`. The jump bar builds itself from whatever seasons exist.

Check your edit with `flutter analyze` before building — it will name the line
if a comma or quote is off.

## Deploying

```sh
./deploy.sh
git add -A && git commit -m "Add September 3 entry" && git push
```

`deploy.sh` runs `flutter build web --release` and copies the output into
`docs/`, which is what GitHub Pages serves. Live about a minute after the push.

## One-time setup

1. **Repo** — `capmcl09-arch/chagres-updates`, public.
2. **Pages** — Settings → Pages → Source: *Deploy from a branch*, Branch `main`, folder **`/docs`**.
3. **Custom domain** — Settings → Pages → `updates.chagresinitiative.org`, then tick *Enforce HTTPS* once the certificate issues.
4. **DNS** — at the registrar holding chagresinitiative.org:

   | Type  | Name      | Value                      |
   |-------|-----------|----------------------------|
   | CNAME | `updates` | `capmcl09-arch.github.io.` |

   The apex record for chagresinitiative.org is untouched — this only adds the
   `updates` subdomain.

## How it responds to screen size

One layout, three thresholds, all in the `Breaks` class in `main.dart`:

- **Reading column** is capped at 940px and centred at any width.
- **Palm margins** appear at ≥1180px, sized `min(10% of width, free space − 24px)`
  and clamped to 90–200px, so they can never crowd the text. Below 1180px they
  are simply not built.
- **Phone layout** below 700px: smaller headings, tighter padding, and the
  masthead buttons wrap instead of sitting in a row.

The scroll view deliberately fills the whole window rather than just the
reading column — otherwise the mouse wheel would do nothing over the margins.
The column is created by padding the slivers instead.

## Notes for future edits

- Entry open/closed state lives in `_openEntries` on `_TimelinePageState`, not
  inside the cards. The list is lazy, so a card that scrolls out of view is
  destroyed; keeping the state in the page is what makes it survive.
- `Breaks.seasonTopGap` must stay larger than `Breaks.barHeight`. `SliverPadding`
  does not forward `maxScrollObstructionExtent`, so `ensureVisible` does not
  compensate for the pinned bar on its own.
- Only the display face (Playfair Display) comes from Google Fonts, exactly as
  the main site does it; body text uses Flutter's bundled default. One font
  request, and the page still reads correctly if it fails.
- `test/widget_test.dart` checks that the page renders, that the language
  toggle works, and that all 27 entries still have both languages filled in.
  Worth running after a content edit: `flutter test`.

Content source: `source/Source_Activities.docx`, prepared August 2026.
