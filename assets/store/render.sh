#!/usr/bin/env bash
# feature-graphic.html을 언어별 1024×500 PNG로 뽑는다. Windows의 Git Bash에서 Chrome을 쓴다.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
HERE="$(pwd -W 2>/dev/null || pwd)"
for lang in ko en vi zh; do
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --default-background-color=00000000 --window-size=1024,500 --virtual-time-budget=2000 \
    --allow-file-access-from-files \
    --screenshot="$HERE/feature-graphic-$lang.png" \
    "file:///$HERE/feature-graphic.html?lang=$lang" 2>/dev/null
  echo "feature-graphic-$lang.png"
done
