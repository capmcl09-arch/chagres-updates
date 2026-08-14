#!/usr/bin/env bash
# Build the site and stage it in docs/, which is what GitHub Pages serves.
set -euo pipefail
cd "$(dirname "$0")"

flutter build web --release

rm -rf docs
cp -r build/web docs

# Flutter copies everything in web/ into the build, so docs/CNAME should
# already exist. Re-create it if the custom domain ever goes missing.
test -f docs/CNAME || printf 'updates.chagresinitiative.org' > docs/CNAME

# Stop GitHub Pages from running the build output through Jekyll.
touch docs/.nojekyll

echo
echo "Built into docs/. To publish:"
echo "  git add -A && git commit -m 'Update timeline' && git push"
