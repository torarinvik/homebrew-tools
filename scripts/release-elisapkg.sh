#!/usr/bin/env bash
# Package a built elisapkg binary, publish it as a GitHub release on
# torarinvik/elisa-pkg, and point Formula/elisapkg.rb at it.
# Usage: scripts/release-elisapkg.sh <version> <path-to-elisapkg-binary>
set -euo pipefail
VERSION="$1"; BIN="$2"
TAP="$(cd "$(dirname "$0")/.." && pwd)"
NAME="elisapkg-${VERSION}-darwin-arm64.tar.gz"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
cp "$BIN" "$WORK/elisapkg"
tar -C "$WORK" -czf "$WORK/$NAME" elisapkg
SHA="$(shasum -a 256 "$WORK/$NAME" | cut -d' ' -f1)"
gh release create "v${VERSION}" "$WORK/$NAME" -R torarinvik/elisa-pkg \
  --title "elisapkg ${VERSION}" --notes "elisapkg ${VERSION} (macOS arm64)"
sed -i '' -E \
  -e "s|releases/download/v[^/]+/elisapkg-[^\"]+|releases/download/v${VERSION}/${NAME}|" \
  -e "s|sha256 \"[^\"]*\"|sha256 \"${SHA}\"|" "$TAP/Formula/elisapkg.rb"
echo "Formula updated: v${VERSION} sha256 ${SHA}"
