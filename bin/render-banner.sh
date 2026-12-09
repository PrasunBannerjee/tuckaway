#!/usr/bin/env bash
#
# Renders bin/banner.html into the two WordPress.org banner PNGs with
# headless Google Chrome. Development only; never ships.
# Needs Google Chrome and an internet connection (the fonts load from
# Google Fonts).
#
# Usage: bash bin/render-banner.sh [output-folder]   (default: .wordpress-org/assets)

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-${ROOT_DIR}/.wordpress-org/assets}"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
SRC="file://${ROOT_DIR}/bin/banner.html"

for scale in 1 2; do
	w=$((772 * scale)); h=$((250 * scale))
	"${CHROME}" --headless=new --disable-gpu --hide-scrollbars \
		--force-device-scale-factor="${scale}" --window-size=772,250 \
		--virtual-time-budget=8000 \
		--screenshot="${OUT}/banner-${w}x${h}.png" "${SRC}" 2>/dev/null
	echo "wrote ${OUT}/banner-${w}x${h}.png"
done
