#!/usr/bin/env bash
# Wrap official CodeAF linux-arm64 static CLI. Verify ≠ compile.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER_UP=0.8.4
VER_DEB="${VER_UP}-1kemi1"
OUT="${OUT:-$ROOT/debs}"
ARCH=arm64
PKG=kemi-codeaf
DL="${DL:-$ROOT/dl}"
BIN_SRC="$DL/codeaf-linux-arm64"
URL="https://github.com/Agent-Field/CodeAF/releases/download/v${VER_UP}/codeaf-linux-arm64"
EXPECT_SHA=bf4c485c77d98a40c7163e9ccdd452d3c06065491d9b045f4e83fad4df13a39e
mkdir -p "$DL" "$OUT"
[[ -f "$BIN_SRC" ]] || curl -fsSL -o "$BIN_SRC" "$URL"
echo "$EXPECT_SHA  $BIN_SRC" | sha256sum -c -
python3 "$ROOT/scripts/lib_static_aarch64.py" "$BIN_SRC"
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/pkg/DEBIAN" "$STAGE/pkg/opt/codeaf" "$STAGE/pkg/usr/bin" "$STAGE/pkg/usr/share/doc/$PKG"
install -m 0755 "$BIN_SRC" "$STAGE/pkg/opt/codeaf/codeaf"
install -m 0644 "$ROOT/licenses/codeaf-LICENSE" "$STAGE/pkg/usr/share/doc/$PKG/copyright"
cat > "$STAGE/pkg/usr/share/doc/$PKG/README.kemi.md" << EOT
# kemi-codeaf
CodeAF $VER_UP official linux-arm64 (static aarch64 EXEC).
Command: codeaf. User supplies credentials as documented upstream.
合主线：gork.bot协助开发
EOT
ln -s /opt/codeaf/codeaf "$STAGE/pkg/usr/bin/codeaf"
INSTALLED_SIZE=$(du -sk "$STAGE/pkg" | awk '{print $1}')
cat > "$STAGE/pkg/DEBIAN/control" << EOT
Package: $PKG
Version: $VER_DEB
Section: devel
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Maintainer: KEMI / gork.bot <noreply@kemi.local>
Description: CodeAF coding agent CLI (arm64)
 Official CodeAF $VER_UP Linux arm64 CLI (static aarch64).
 Apache-2.0. User supplies credentials. gork.bot协助开发.
EOT
DEB="$OUT/${PKG}_${VER_DEB}_${ARCH}.deb"
dpkg-deb --root-owner-group --build "$STAGE/pkg" "$DEB"
sha256sum "$DEB" | tee "$DEB.sha256"
ls -la "$DEB"
