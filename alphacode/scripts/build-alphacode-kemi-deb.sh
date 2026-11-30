#!/usr/bin/env bash
# Wrap official alphacode linux-musl-aarch64 static CLI. Verify ≠ compile.
# Official gnu linux-arm64 is MAX_GLIBC 2.34 — not used.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER_UP=1.1.25
VER_DEB="${VER_UP}-1kemi1"
OUT="${OUT:-$ROOT/debs}"
ARCH=arm64
PKG=kemi-alphacode
DL="${DL:-$ROOT/dl}"
TAR="$DL/alphacode-linux-musl-aarch64.tar.gz"
URL="https://github.com/dragonked2/alphacode/releases/download/v${VER_UP}/alphacode-linux-musl-aarch64.tar.gz"
EXPECT_SHA=21b3dc19f77aedacb0eb5ff3a64968f478d9583420e070a0df1a26b002ccc00f
mkdir -p "$DL" "$OUT"
[[ -f "$TAR" ]] || curl -fsSL -o "$TAR" "$URL"
echo "$EXPECT_SHA  $TAR" | sha256sum -c -
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/extract"
tar -xzf "$TAR" -C "$STAGE/extract"
BIN="$STAGE/extract/alphacode"
test -x "$BIN"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$BIN"
mkdir -p "$STAGE/pkg/DEBIAN" "$STAGE/pkg/opt/alphacode" "$STAGE/pkg/usr/bin" "$STAGE/pkg/usr/share/doc/$PKG"
install -m 0755 "$BIN" "$STAGE/pkg/opt/alphacode/alphacode"
install -m 0644 "$ROOT/licenses/alphacode-LICENSE" "$STAGE/pkg/usr/share/doc/$PKG/copyright"
cat > "$STAGE/pkg/usr/share/doc/$PKG/README.kemi.md" << EOT
# kemi-alphacode
AlphaCode $VER_UP official linux-musl-aarch64 (static aarch64 EXEC).
Official gnu linux-arm64 requires GLIBC 2.34 and is not packaged.
Command: alphacode. User supplies credentials as documented upstream.
合主线：gork.bot协助开发
EOT
ln -s /opt/alphacode/alphacode "$STAGE/pkg/usr/bin/alphacode"
INSTALLED_SIZE=$(du -sk "$STAGE/pkg" | awk '{print $1}')
cat > "$STAGE/pkg/DEBIAN/control" << EOT
Package: $PKG
Version: $VER_DEB
Section: devel
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Maintainer: KEMI / gork.bot <noreply@kemi.local>
Description: AlphaCode coding agent CLI (arm64)
 Official AlphaCode $VER_UP Linux musl aarch64 CLI (static aarch64).
 MIT. User supplies credentials. gork.bot协助开发.
EOT
DEB="$OUT/${PKG}_${VER_DEB}_${ARCH}.deb"
dpkg-deb --root-owner-group --build "$STAGE/pkg" "$DEB"
sha256sum "$DEB" | tee "$DEB.sha256"
ls -la "$DEB"
