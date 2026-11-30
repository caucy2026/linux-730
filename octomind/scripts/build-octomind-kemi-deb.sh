#!/usr/bin/env bash
# Wrap official octomind aarch64-unknown-linux-musl static CLI. Verify ≠ compile.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER_UP=0.76.3
VER_DEB="${VER_UP}-1kemi1"
OUT="${OUT:-$ROOT/debs}"
ARCH=arm64
PKG=kemi-octomind
DL="${DL:-$ROOT/dl}"
TAR="$DL/octomind-0.76.3-aarch64-unknown-linux-musl.tar.gz"
URL="https://github.com/Muvon/octomind/releases/download/${VER_UP}/octomind-0.76.3-aarch64-unknown-linux-musl.tar.gz"
EXPECT_SHA=25bb22c4921f12261406ac643cdee7467f724a2471633b84ba6a27ee1c398eda
mkdir -p "$DL" "$OUT"
[[ -f "$TAR" ]] || curl -fsSL -o "$TAR" "$URL"
echo "$EXPECT_SHA  $TAR" | sha256sum -c -
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/extract"
tar -xzf "$TAR" -C "$STAGE/extract"
BIN="$STAGE/extract/octomind"
test -x "$BIN"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$BIN"
mkdir -p "$STAGE/pkg/DEBIAN" "$STAGE/pkg/opt/octomind" "$STAGE/pkg/usr/bin" "$STAGE/pkg/usr/share/doc/$PKG"
install -m 0755 "$BIN" "$STAGE/pkg/opt/octomind/octomind"
install -m 0644 "$ROOT/licenses/octomind-LICENSE" "$STAGE/pkg/usr/share/doc/$PKG/copyright"
cat > "$STAGE/pkg/usr/share/doc/$PKG/README.kemi.md" << EOT
# kemi-octomind
Octomind $VER_UP official aarch64-unknown-linux-musl (static aarch64 EXEC).
Command: octomind. User supplies credentials as documented upstream.
合主线：gork.bot协助开发
EOT
ln -s /opt/octomind/octomind "$STAGE/pkg/usr/bin/octomind"
INSTALLED_SIZE=$(du -sk "$STAGE/pkg" | awk '{print $1}')
cat > "$STAGE/pkg/DEBIAN/control" << EOT
Package: $PKG
Version: $VER_DEB
Section: devel
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Maintainer: KEMI / gork.bot <noreply@kemi.local>
Description: Octomind coding agent CLI (arm64)
 Official Octomind $VER_UP Linux musl aarch64 CLI (static aarch64).
 Apache-2.0. User supplies credentials. gork.bot协助开发.
EOT
DEB="$OUT/${PKG}_${VER_DEB}_${ARCH}.deb"
dpkg-deb --root-owner-group --build "$STAGE/pkg" "$DEB"
sha256sum "$DEB" | tee "$DEB.sha256"
ls -la "$DEB"
