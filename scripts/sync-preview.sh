#!/usr/bin/env bash
set -Eeuo pipefail
if (($# != 1)); then
  echo "Usage: scripts/sync-preview.sh /path/to/meshcore-timeline-checkout" >&2
  exit 2
fi
source_repo=$(cd -- "$1" && pwd)
for path in web/index.html web/app.js assets/fonts/Lora-Variable.ttf assets/fonts/Ubuntu-Light.ttf; do
  [[ -f "$source_repo/$path" ]] || { echo "Missing $source_repo/$path" >&2; exit 1; }
done
install -D "$source_repo/web/index.html" preview/index.html
install -D "$source_repo/web/app.js" preview/app.js
install -D "$source_repo/assets/fonts/Lora-Variable.ttf" assets/fonts/Lora-Variable.ttf
install -D "$source_repo/assets/fonts/Ubuntu-Light.ttf" assets/fonts/Ubuntu-Light.ttf
revision=$(git -C "$source_repo" rev-parse HEAD)
printf '%s\n' "$revision" > PREVIEW_SOURCE_REV
printf 'Updated preview snapshot from %s\n' "$revision"
