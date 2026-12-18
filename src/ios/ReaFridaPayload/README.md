# ReaFridaPayload (jb 1.42)

Offline payload staged into the guest on first kernel boot by
`ReaFridaInstaller` (RootfsManager.swift) and installed by
`install-rea-frida.sh`. First install needs network for `apk add`
runtime dependencies; the bundles below install offline.

Expected files (from doimty/minis-ish releases, GPL-3.0):

- `install-rea-frida.sh` — guest wrapper (this repo)
- `install.sh`, `SHA256SUMS`,
  `rea-ish-7.0.0-ish.4-alpine3.21-aarch64.tar.zst`,
  `rea-radare2-6.2.6-alpine3.21-aarch64.tar.zst`,
  `rea-r2ghidra-6.2.6-alpine3.21-aarch64.tar.zst`
  — release `rea-v7.0.0-ish.4`
- `frida-17.32.1-ish-musl-aarch64-global.zip` (+ `.sha256`)
  — release `frida-v17.32.1`

Frida client 17.32.1 requires frida-server 17.32.1 on the phone.
