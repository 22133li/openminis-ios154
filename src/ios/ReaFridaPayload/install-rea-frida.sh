#!/bin/sh
# [jb-1.42] Guest-side installer for the bundled REA + Frida payload.
# Usage: sh install-rea-frida.sh <stage-dir>
# Payload (doimty/minis-ish, GPL-3.0): REA 7.0.0-ish.4 + radare2 6.2.6 +
# r2ghidra offline bundles, Frida 17.32.1 client ZIP. The bundles install
# offline; apk runtime dependencies need network on first install.
set -eu
STAGE="$1"
MARKER_DIR=/var/lib/minis-rea-frida
MARKER="$MARKER_DIR/installed-1.42"
[ -f "$MARKER" ] && { echo "already installed"; exit 0; }
echo "== apk runtime dependencies (needs network on first install) =="
apk add --no-cache nodejs npm python3 py3-pip procps-ng file binutils jq \
  libstdc++ zstd tar ca-certificates curl unzip
echo "== Frida 17.32.1 client (offline ZIP) =="
cd "$STAGE"
sha256sum -c frida-17.32.1-ish-musl-aarch64-global.zip.sha256
rm -rf /tmp/frida-extract && mkdir -p /tmp/frida-extract
unzip -q frida-17.32.1-ish-musl-aarch64-global.zip -d /tmp/frida-extract
FRIDA_INSTALL=$(find /tmp/frida-extract -name install.sh | head -1)
[ -n "$FRIDA_INSTALL" ]
sh "$FRIDA_INSTALL"
rm -rf /tmp/frida-extract
echo "== REA 7.0.0-ish.4 + radare2 6.2.6 + r2ghidra (offline bundles) =="
# No --with-frida: Frida was just installed from the staged ZIP above, so
# the REA installer must not fetch it again online. --bundle/--radare2/
# --r2ghidra point at the staged files; SHA256SUMS beside them is checked
# by the installer itself.
sh "$STAGE/install.sh" \
  --bundle "$STAGE/rea-ish-7.0.0-ish.4-alpine3.21-aarch64.tar.zst" \
  --radare2 "$STAGE/rea-radare2-6.2.6-alpine3.21-aarch64.tar.zst" \
  --r2ghidra "$STAGE/rea-r2ghidra-6.2.6-alpine3.21-aarch64.tar.zst"
echo "== verify =="
command -v rea-ish
/opt/radare2/bin/radare2 -v | head -1
python3 -c 'import frida; print("frida", frida.__version__)'
mkdir -p "$MARKER_DIR"
date > "$MARKER"
echo "== done: REA + Frida installed =="
