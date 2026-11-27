# Antigravity for Android - Moto G40 Fusion fork

Fork: https://github.com/Omdas11/antigravity-android
Upstream: https://github.com/werdio325-png/antigravity-android (v2.4.1, core 2.11.0)

This fork is tuned for one device: **Moto G40 Fusion**.

## Device

- Chip: Snapdragon 732G (Kryo 470, ARMv8.2-A, Adreno 618)
- RAM / storage: 6GB / 128GB
- Screen: 6.8in, 1080x2460, 120Hz
- Android: 11 (upgradable to 12)
- Battery: 6000 mAh
- Root: not required. OEM unlocking is ON, bootloader not confirmed unlocked.

## What changed in this fork

1. **Standard build only - region bypass removed.**
   Upstream ships `antigravity-region-bypass.apk` which bypasses Google's
   account eligibility check. That is a ToS violation and a ban risk.
   This fork rejects `--region-bypass` / `--bypass` in `build-g40.sh`
   and always builds with `--no-bypass`.
2. **G40 profile:** `config/device-moto-g40-fusion.env`
   Documents the chip, RAM, screen, LSE, UI and daemon defaults.
   Snapdragon 732G has ARMv8.1 LSE natively, so `liblse_compat.so`
   is fallback only - do not force it on this device.
3. **Phone-first defaults:** mobile UI by default (not desktop mode),
   `agy-daemon` off by default on 6GB RAM. Enable it only if you need
   scheduled / file-watch tasks.
4. **No other upstream code changed.** Package stays `com.agy`,
   port 45157, target SDK 28 (required - Android 10+ only allows
   exec from the app data dir when the app targets API <= 28).

## Build (on a computer, not on the phone)

```bash
bash build-g40.sh
# output: dist/antigravity.apk (standard only)
```

Do NOT run `bash build.sh --region-bypass` in this fork - `build-g40.sh`
is the intended entry point. The old `build.sh` is still upstream code
and is not used for G40 builds.

You need: python3, aapt, javac, java, apksigner. Release signing needs
your own keystore - never commit secrets; see `config/tools.env`.

## Install on the G40

1. Copy `dist/antigravity.apk` to the phone.
2. Install it. Grant Storage / All Files Access when asked.
3. Sign in with Google. **Use a spare Google account first, not your
   main account**, and test one small paper before using it for real work.
4. Skip Shizuku at first. It gives ADB-level access (uid=2000) and is
   optional, not required.
5. Install runtimes in the in-app terminal if needed:
   `pkg update && pkg install git python nodejs`

## What this does NOT fix

- **Antigravity quota is unchanged.** Google's free weekly quota still
  applies per Google account. On the main account, 1 PDF cost ~50% of
  a weekly quota (~2 papers/week). This app does not give you more quota.
- **Upstream is paused.** Upstream README says the project is
  temporarily on hold for several months. If Google changes Antigravity,
  this fork may break until upstream (or this fork) is updated.
- **It is still a full IDE UI**, not the small-screen editor built
  separately as artifact `small-screen-editor` (Write / Photo / Preview /
  Check, for friends who do not know markdown). For paper verification,
  that editor is the better fit; this APK is for full code work.

## Safety

- Verify `SHA256SUMS.txt` for any APK you did not build yourself.
- Never install the upstream `antigravity-region-bypass.apk`.
- Never paste your GitHub / Google / API keys into the app chat or
  commit them. Each friend uses their own GitHub account and their own
  free Gemini API key - never share one key.
