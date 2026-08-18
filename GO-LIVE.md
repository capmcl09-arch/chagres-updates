# Going live — step by step

Everything in the code is finished and committed. What is left is the part that
needs your GitHub login and your machine (I have no credentials and no Flutter
compiler in my sandbox).

Roughly 10 minutes. Do them in order — step 3 must happen before step 4.

**Good news:** your DNS is already correct. I checked, and
`updates.chagresinitiative.org` is already a CNAME pointing at
`capmcl09-arch.github.io`, resolving to GitHub's four Pages IPs
(185.199.108–111.153), and it is **not** proxied through Cloudflare — which is
exactly how GitHub Pages needs it. So there is no DNS work to do.

---

## Step 1 — Create the empty repo (in the browser, where you are now)

1. On github.com, click the **+** in the top-right → **New repository**
2. **Owner:** `capmcl09-arch`
3. **Repository name:** `chagres-updates` ← must match exactly, the remote is
   already wired to this name
4. **Public** (GitHub Pages on a free plan requires public)
5. **Leave every "Initialize this repository with…" box UNCHECKED** — no README,
   no .gitignore, no license. The repo must be completely empty or the push in
   step 3 will be rejected.
6. Click **Create repository**

You'll land on a page that says "Quick setup". Ignore the commands it suggests —
ours are below.

---

## Step 2 — Build the site (Terminal)

Open Terminal and run:

```sh
cd ~/Desktop/updates_chagres_flutter
rm -rf _to_delete
./setup.sh
```

`setup.sh` does four things: fetches packages, runs the analyzer, runs the
tests, and builds the site into `docs/`.

**What you should see:** version info, then `Analyzing...  No issues found!`,
then `All tests passed!`, then a build, then a summary box.

**If the analyzer reports an error**, stop and paste it to me — I wrote this
code without being able to compile it, so that is the one place a mistake could
surface. Everything else is safe to keep going through.

**If it says `Flutter is not on your PATH`**, open the folder in VS Code
instead (`code .`) and use its Flutter tooling, or install Flutter first.

---

## Step 3 — Commit the build and push

Still in the same folder:

```sh
git add -A
git commit -m "Build the site into docs/"
git push -u origin main
```

This is the step that needs your GitHub login.

- If it just works, you're done with this step.
- **If it asks for a username and password:** GitHub no longer accepts account
  passwords here. Use your GitHub username and a **Personal Access Token** as
  the password (github.com → your avatar → Settings → Developer settings →
  Personal access tokens → Tokens (classic) → Generate new token → tick the
  `repo` scope).
- **Easier alternative:** in VS Code, open the folder, go to the Source Control
  panel in the left sidebar, and click **Publish Branch** / **Sync Changes**.
  VS Code handles the GitHub sign-in for you in a browser popup.

**What you should see:** the repo page now lists `lib/`, `web/`, `docs/`,
`README.md`, and so on.

---

## Step 4 — Turn on GitHub Pages

On the new repo's page:

1. **Settings** (top tab bar of the repo, not your account settings)
2. **Pages** in the left sidebar
3. Under **Build and deployment → Source**, choose **Deploy from a branch**
4. Under **Branch**, set the two dropdowns to **`main`** and **`/docs`**
   ← the folder is `/docs`, not `/ (root)`
5. Click **Save**
6. A **Custom domain** box appears below. Type `updates.chagresinitiative.org`
   and click **Save**

GitHub will show "DNS check in progress" for a moment. Because your DNS is
already correct it should go green quickly.

7. Wait for the **Enforce HTTPS** checkbox to become clickable — this takes
   anywhere from a minute to about 15 while GitHub issues the certificate.
   Then tick it.

**What you should see:** a green banner reading "Your site is live at
https://updates.chagresinitiative.org/".

---

## Step 5 — Check it

Open <https://updates.chagresinitiative.org> and confirm:

- The gold "Activity Timeline" heading and the Chagres seal
- Clicking a dated entry expands it to show Institutions / Participants / bullets
- **Español** switches every entry to Spanish
- Dragging the window narrow: the palm margins disappear below about 1180px and
  the layout becomes a clean single column
- The two season links at the top stay pinned as you scroll

If you get a 404 for the first few minutes, that's normal — the first Pages
build takes a moment. Refresh.

---

## Step 6 — Publish the button on the main site

This is a separate repo. The code change is already written and **staged** — I
could not run the commit from my sandbox because the file bridge can't read one
of the Android icon files in that repo, which makes git's index refresh fail.
On your own machine it will just work.

```sh
cd ~/Desktop/chagres_flutter_site
git commit -m "Add an Activity Timeline button to the Stay Updated section"
flutter build web --release
cp -r build/web/* docs/
git add -A
git commit -m "Rebuild site with the Activity Timeline button"
git push
```

**What you should see:** on chagresinitiative.org, in the "Stay Updated"
section, a new gold button reading **View the Activity Timeline** sitting above
the two Substack buttons. It opens the new page in a new tab, and switches to
"Ver la Cronología de Actividades" in Spanish.

---

## From now on, updating the timeline

Add or edit entries in `lib/timeline_data.dart`, then:

```sh
cd ~/Desktop/updates_chagres_flutter
./deploy.sh
git add -A && git commit -m "Add the October regional congress session" && git push
```

Live about a minute later. In VS Code there is also a task that does all three
and just prompts you for the commit message
(**Cmd+Shift+P → Tasks: Run Task → Timeline: build, commit and push**).

---

## If something goes wrong

| Symptom | Cause / fix |
|---|---|
| `flutter analyze` reports an **error** | Send me the message. This is the one real risk — I couldn't compile. |
| Push rejected, "updates were rejected" | The repo wasn't created empty. Delete it and redo step 1 with every checkbox unchecked. |
| Pages says "There isn't a `docs` folder" | `./setup.sh` didn't finish, so `docs/` was never built. Re-run step 2, then step 3. |
| **Enforce HTTPS** stays greyed out | The certificate hasn't issued yet. Wait, reload the Pages settings page. If it's still grey after an hour, remove the custom domain, save, re-add it, save. |
| Site loads but the headings look plain | Playfair Display couldn't be fetched from Google Fonts. Harmless — the page falls back to a default serif. |
| Custom domain box says it's already in use | Another repo has claimed it. Only the main site should have a CNAME, and its is the apex domain — check no other repo has `updates.chagresinitiative.org` in a CNAME file. |
