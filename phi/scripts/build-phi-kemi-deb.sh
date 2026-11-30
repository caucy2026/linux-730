#!/usr/bin/env bash
# Wrap official phi linux_arm64 static CLI. Verify ≠ compile.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER_UP=0.30.2
VER_DEB="${VER_UP}-1kemi1"
OUT="${OUT:-$ROOT/debs}"
ARCH=arm64
PKG=kemi-phi
DL="${DL:-$ROOT/dl}"
TAR="$DL/phi_0.30.2_linux_arm64.tar.gz"
URL="https://github.com/pulseaiclub/phi/releases/download/v${VER_UP}/phi_0.30.2_linux_arm64.tar.gz"
EXPECT_SHA=d4722deb5fe02933119f6a1915e851f080f01b076021e8c10505b435935c5476
mkdir -p "$DL" "$OUT"
[[ -f "$TAR" ]] || curl -fsSL -o "$TAR" "$URL"
echo "$EXPECT_SHA  $TAR" | sha256sum -c -
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/extract"
tar -xzf "$TAR" -C "$STAGE/extract"
BIN="$STAGE/extract/phi"
test -x "$BIN"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$BIN"
mkdir -p "$STAGE/pkg/DEBIAN" "$STAGE/pkg/opt/phi" "$STAGE/pkg/usr/bin" "$STAGE/pkg/usr/share/doc/$PKG"
install -m 0755 "$BIN" "$STAGE/pkg/opt/phi/phi"
install -m 0644 "$ROOT/licenses/phi-LICENSE" "$STAGE/pkg/usr/share/doc/$PKG/copyright"
cat > "$STAGE/pkg/usr/share/doc/$PKG/README.kemi.md" << EOT
# kemi-phi
phi $VER_UP official linux_arm64 (static aarch64 EXEC).
Command: phi. User supplies credentials as documented upstream.
合主线：gork.bot协助开发
EOT
ln -s /opt/phi/phi "$STAGE/pkg/usr/bin/phi"
INSTALLED_SIZE=$(du -sk "$STAGE/pkg" | awk '{print $1}')
cat > "$STAGE/pkg/DEBIAN/control" << EOT
Package: $PKG
Version: $VER_DEB
Section: devel
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Maintainer: KEMI / gork.bot <noreply@kemi.local>
Description: phi coding agent CLI (arm64)
 Official phi $VER_UP Linux arm64 CLI (static aarch64).
 MIT. User supplies credentials. gork.bot协助开发.
EOT
DEB="$OUT/${PKG}_${VER_DEB}_${ARCH}.deb"
dpkg-deb --root-owner-group --build "$STAGE/pkg" "$DEB"
sha256sum "$DEB" | tee "$DEB.sha256"
ls -la "$DEB"
