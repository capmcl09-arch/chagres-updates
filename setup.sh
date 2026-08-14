#!/usr/bin/env bash
# One-time setup: fetch packages, check the code, run the tests, build the
# site into docs/. Safe to re-run at any point.
set -euo pipefail
cd "$(dirname "$0")"

step() { printf '\n\033[1;33m==> %s\033[0m\n' "$1"; }

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter is not on your PATH."
  echo "Install it (https://docs.flutter.dev/get-started/install/macos), then re-run ./setup.sh"
  exit 1
fi

step "flutter --version"
flutter --version

step "Fetching packages"
flutter pub get

step "Analyzing"
# --no-fatal-infos so a style hint doesn't stop the build; real errors and
# warnings still fail here.
flutter analyze --no-fatal-infos

step "Running tests"
flutter test

step "Building the site into docs/"
./deploy.sh

cat <<'MSG'

────────────────────────────────────────────────────────────────────────
Everything built. What is left is the part that needs your GitHub login:

  1. Create an empty PUBLIC repo named  chagres-updates
     on github.com/capmcl09-arch  (no README, no .gitignore)

  2. Push — the remote is already configured:

       git push -u origin main

  3. On GitHub: Settings -> Pages
       Source: Deploy from a branch
       Branch: main      Folder: /docs
       Custom domain: updates.chagresinitiative.org
       Tick "Enforce HTTPS" once the certificate is issued

  4. At your DNS registrar, add ONE record:
       Type: CNAME   Name: updates   Value: capmcl09-arch.github.io.
     Leave the existing chagresinitiative.org records alone.

From then on, publishing an update is:  ./deploy.sh && git add -A &&
git commit -m "..." && git push
────────────────────────────────────────────────────────────────────────

MSG
