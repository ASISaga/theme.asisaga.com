#!/usr/bin/env bash
# Build a subdomain site against this checkout of the theme, the way GitHub
# Pages' remote_theme does: the theme's _layouts, _includes, _sass and assets
# are laid down first, and the site's own files win over them.
#
# Usage: tools/build-with-theme.sh <site-dir> [dest-dir]
# Needs the github-pages gem set (jekyll 3.10) on PATH.
set -euo pipefail

theme="$(cd "$(dirname "$0")/.." && pwd)"
site="$(cd "${1:?usage: build-with-theme.sh <site-dir> [dest-dir]}" && pwd)"
dest="${2:-$site/_site}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

for dir in _layouts _includes _sass assets; do
  if [ -d "$theme/$dir" ]; then cp -R "$theme/$dir" "$work/"; fi
done
tar -C "$site" --exclude=./.git --exclude=./node_modules --exclude=./_site -cf - . | tar -C "$work" -xf -

# The theme is already in place, so stop remote_theme fetching it again.
printf 'remote_theme: null\n' > "$work/_config.offline.yml"

cd "$work"
LANG=C.UTF-8 LC_ALL=C.UTF-8 jekyll build -d "$dest" --config _config.yml,_config.offline.yml
