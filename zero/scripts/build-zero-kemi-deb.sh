#!/usr/bin/env bash
# Wrap official Zero linux-arm64 CLI tree. Verify ≠ compile.
# Omit foreign-arch helper binaries from the arm64 deb (not a rebuild).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VER_UP=0.14.0
VER_DEB="${VER_UP}-1kemi1"
OUT="${OUT:-$ROOT/debs}"
ARCH=arm64
PKG=kemi-zero
DL="${DL:-$ROOT/dl}"
TAR="$DL/zero-v0.14.0-linux-arm64.tar.gz"
URL="https://github.com/Twigpine/zero/releases/download/v${VER_UP}/zero-v0.14.0-linux-arm64.tar.gz"
EXPECT_SHA=cceeda4526c105aee85401eacfba545befb842974ec76c2ca7ca8676b3161448
mkdir -p "$DL" "$OUT"
[[ -f "$TAR" ]] || curl -fsSL -o "$TAR" "$URL"
echo "$EXPECT_SHA  $TAR" | sha256sum -c -
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/extract"
tar -xzf "$TAR" -C "$STAGE/extract"
# tarball root is the files themselves
test -x "$STAGE/extract/zero"
test -x "$STAGE/extract/zero-linux-sandbox"
test -x "$STAGE/extract/zero-seccomp"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$STAGE/extract/zero"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$STAGE/extract/zero-linux-sandbox"
python3 "$ROOT/scripts/lib_static_aarch64.py" "$STAGE/extract/zero-seccomp"
python3 "$ROOT/scripts/strip_zero_foreign_arch.py" "$STAGE/extract"
mkdir -p "$STAGE/pkg/DEBIAN" "$STAGE/pkg/opt/zero" "$STAGE/pkg/usr/bin" "$STAGE/pkg/usr/share/doc/$PKG"
# copy official tree (already stripped) into /opt/zero
cp -a "$STAGE/extract/." "$STAGE/pkg/opt/zero/"
chmod 0755 "$STAGE/pkg/opt/zero/zero" "$STAGE/pkg/opt/zero/zero-linux-sandbox" "$STAGE/pkg/opt/zero/zero-seccomp"
install -m 0644 "$ROOT/licenses/zero-LICENSE" "$STAGE/pkg/usr/share/doc/$PKG/copyright"
cat > "$STAGE/pkg/usr/share/doc/$PKG/README.kemi.md" << EOT
# kemi-zero
Zero $VER_UP official linux-arm64 tarball (static aarch64 EXEC for zero / zero-linux-sandbox / zero-seccomp).
Foreign-arch helper binaries (x86_64 / darwin / win) were omitted from this arm64 package; aarch64 helpers remain (MAX_GLIBC 2.28).
 /usr/bin/zero points at the native binary, not the Node wrapper (101 may not have Node ≥ 18).
Command: zero. User supplies credentials as documented upstream.
合主线：gork.bot协助开发
EOT
ln -s /opt/zero/zero "$STAGE/pkg/usr/bin/zero"
# sanity: no amd64-only residual ELF
python3 /workspace/t157-pack/scripts/probe_elf_abi.py "$STAGE/pkg/opt/zero"
INSTALLED_SIZE=$(du -sk "$STAGE/pkg" | awk '{print $1}')
cat > "$STAGE/pkg/DEBIAN/control" << EOT
Package: $PKG
Version: $VER_DEB
Section: devel
Priority: optional
Architecture: $ARCH
Installed-Size: $INSTALLED_SIZE
Maintainer: KEMI / gork.bot <noreply@kemi.local>
Description: Zero coding agent CLI (arm64)
 Official Zero $VER_UP Linux arm64 CLI (static aarch64 + U20-safe helpers).
 MIT. User supplies credentials. gork.bot协助开发.
EOT
DEB="$OUT/${PKG}_${VER_DEB}_${ARCH}.deb"
dpkg-deb --root-owner-group --build "$STAGE/pkg" "$DEB"
sha256sum "$DEB" | tee "$DEB.sha256"
ls -la "$DEB"
# confirm deb architecture
dpkg-deb -I "$DEB" | sed -n '1,20p'
