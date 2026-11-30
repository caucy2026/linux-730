#!/usr/bin/env python3
"""Omit foreign-arch helper binaries from an official Zero linux-arm64 tree. Not a rebuild."""
import os, subprocess, sys
from pathlib import Path

root = Path(sys.argv[1])
removed = []
needles = (
    "darwin", "win32", "windows", "linux-x64", "linux-x64-musl",
    "linux-amd64", "x86_64", "amd64",
)
keep_names = {"zero", "zero-linux-sandbox", "zero-seccomp"}

def is_foreign_name(p: Path) -> bool:
    parts = p.as_posix().lower().split("/")
    blob = "/".join(parts[-4:])
    if "arm64" in blob or "aarch64" in blob:
        return False
    return any(n in blob for n in needles)

def elf_ident(p: Path) -> bytes:
    with p.open("rb") as f:
        return f.read(4)

for p in list(root.rglob("*")):
    if not p.is_file() or p.is_symlink():
        continue
    if p.name in keep_names:
        continue
    if not is_foreign_name(p):
        continue
    try:
        magic = elf_ident(p)
    except OSError:
        continue
    if magic == b"\x7fELF":
        ident = subprocess.check_output(["readelf", "-h", str(p)], text=True, errors="replace")
        if "AArch64" in ident:
            continue
        p.unlink()
        removed.append(str(p.relative_to(root)))
    elif magic.startswith(b"MZ") or magic in (b"\xcf\xfa\xed\xfe", b"\xca\xfe\xba\xbe"):
        p.unlink()
        removed.append(str(p.relative_to(root)))
    elif p.suffix.lower() in {".node", ".so", ".dylib", ".dll", ".exe"}:
        p.unlink()
        removed.append(str(p.relative_to(root)))

for p in list(root.rglob("*")):
    if not p.is_file() or p.is_symlink():
        continue
    try:
        if elf_ident(p) != b"\x7fELF":
            continue
    except OSError:
        continue
    ident = subprocess.check_output(["readelf", "-h", str(p)], text=True, errors="replace")
    if "AArch64" not in ident:
        p.unlink()
        removed.append(str(p.relative_to(root)) + " (non-aarch64 ELF)")

rc = subprocess.run(["python3", "/workspace/t157-pack/scripts/probe_elf_abi.py", str(root)])
if rc.returncode != 0:
    sys.exit("zero tree ABI probe failed after stripping foreign-arch helpers")
print("REMOVED_FOREIGN", len(removed))
for r in removed:
    print("  -", r)
