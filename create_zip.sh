#!/usr/bin/env bash
set -euo pipefail

# create_zip.sh
# Creates a site/ directory with current files and makes a ZIP archive
# Usage: ./create_zip.sh [output.zip]

OUT=${1:-../carlos-caceres-site.zip}
TMPDIR=$(mktemp -d)

echo "Preparing site content in $TMPDIR/site"
mkdir -p "$TMPDIR/site/assets/images"

# Copy files from repo tree (assumes script run from repo root)
cp -r index.html "$TMPDIR/site/"
cp -r assets/images/* "$TMPDIR/site/assets/images/" || true

pushd "$TMPDIR" > /dev/null
zip -r "$OUT" site > /dev/null
popd > /dev/null

echo "Created ZIP: $OUT"

echo "To convert to base64 and copy to clipboard (macOS):"
echo "  base64 \"$OUT\" | pbcopy"

echo "To convert to base64 (Linux):"
echo "  base64 \"$OUT\" > \"$OUT.b64\""

echo "To split into 3MB parts (if needed):"
echo "  split -b 3000000 \"$OUT.b64\" part_"

# Clean up
rm -rf "$TMPDIR"
