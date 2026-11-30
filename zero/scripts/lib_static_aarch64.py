#!/usr/bin/env python3
"""Fail unless path is static aarch64 EXEC (or DYN without INTERP is not accepted — want no INTERP, no NEEDED)."""
import subprocess, sys
p = sys.argv[1]
ident = subprocess.check_output(["readelf", "-h", p], text=True, errors="replace")
if "AArch64" not in ident:
    sys.exit(f"not aarch64: {p}")
interp = subprocess.check_output(["readelf", "-l", p], text=True, errors="replace")
if "Requesting program interpreter" in interp:
    sys.exit(f"unexpected INTERP (want static): {p}")
dyn = subprocess.run(["readelf", "-d", p], capture_output=True, text=True)
if "NEEDED" in dyn.stdout:
    sys.exit(f"unexpected NEEDED: {p}")
print(f"PROBE static aarch64 no INTERP no NEEDED: {p}")
