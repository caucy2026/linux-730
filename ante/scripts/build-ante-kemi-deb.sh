#!/usr/bin/env bash
# Wrap official ante linux-arm64-musl static CLI. Verify ≠ compile.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER_UP=0.4.1
VER_DEB="${VER_UP}-1kemi1"
OUT="${OUT:-$ROOT/debs}"
ARCH=arm64
PKG=kemi-ante
DL="${DL:-$ROOT/dl}"
TAR="$DL/ante-v0.4.1-linux-arm64-musl.tar.gz"
URL="https://github.com/AntigmaLabs/ante/releases/download/v${VER_UP}/ante-v0.4.1-linux-arm64-musl.tar.gz"
EXPECT_SHA=305226b309f2cf7f97b577da64336362ce6ddbadd6a699a78bf5d2393d4a5e2f
mkdir -p "$DL" "$OUT"
[[ -f "$TAR" ]] || curl -fsSL -o "$TAR" "$URL"
echo "$EXPECT_SHA  $TAR" | sha256sum -c -
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/extract"
tar -xzf "$TAR" -C "$STAGE/extract"
BIN="$STAGE/extract/ante"
test -x "$BIN"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$BIN"
mkdir -p "$STAGE/pkg/DEBIAN" "$STAGE/pkg/opt/ante" "$STAGE/pkg/usr/bin" "$STAGE/pkg/usr/share/doc/$PKG"
install -m 0755 "$BIN" "$STAGE/pkg/opt/ante/ante"
install -m 0644 "$ROOT/licenses/ante-LICENSE" "$STAGE/pkg/usr/share/doc/$PKG/copyright"
cat > "$STAGE/pkg/usr/share/doc/$PKG/README.kemi.md" << EOT
# kemi-ante
Ante $VER_UP official linux-arm64-musl (static aarch64 EXEC).
Command: ante. User supplies credentials as documented upstream.
合主线：gork.bot协助开发
EOT
ln -s /opt/ante/ante "$STAGE/pkg/usr/bin/ante"
INSTALLED_SIZE=$(du -sk "$STAGE/pkg" | awk '{print $1}')
cat > "$STAGE/pkg/DEBIAN/control" << EOT
Package: $PKG
Version: $VER_DEB
Section: devel
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Maintainer: KEMI / gork.bot <noreply@kemi.local>
Description: Ante coding agent CLI (arm64)
 Official Ante $VER_UP Linux arm64 musl CLI (static aarch64).
 Apache-2.0. User supplies credentials. gork.bot协助开发.
EOT
DEB="$OUT/${PKG}_${VER_DEB}_${ARCH}.deb"
dpkg-deb --root-owner-group --build "$STAGE/pkg" "$DEB"
sha256sum "$DEB" | tee "$DEB.sha256"
ls -la "$DEB"
