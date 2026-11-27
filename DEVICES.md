# Devices - Antigravity for Android fork

Fork: https://github.com/Omdas11/antigravity-android

One APK binary runs on all three devices below - all are ARM64.
The per-device files are profiles and build wrappers only: they set
the right defaults for RAM, screen and chip, and they all build the
same standard APK (`dist/antigravity.apk`, package `com.agy`).
There is no separate binary per phone.

## 1. Moto G40 Fusion (primary)

- Chip: Snapdragon 732G, 6GB RAM / 128GB
- Screen: 6.8in 1080x2460, 120Hz, Android 11
- Profile: `config/device-moto-g40-fusion.env`
- Build: `bash build-g40.sh`
- Notes: LSE native, daemon off, mobile UI, no root, Shizuku optional.

## 2. Pixel 6a

- Chip: Google Tensor (2x Cortex-X1 2.8GHz + 2x A76 2.25GHz + 4x A55 1.8GHz, Mali-G78 MP20)
- RAM / storage: 6GB LPDDR5 / 128GB UFS 3.1
- Screen: 6.1in OLED 1080x2400, 60Hz
- Android: 12 launch, Battery: 4410 mAh
- Profile: `config/device-pixel-6a.env`
- Build: `bash build-pixel6a.sh`
- Notes: LSE native (X1/A76), daemon off, mobile UI. Smallest screen
  of the three - use mobile UI, not desktop mode. Tensor runs warmer
  than the other two, so keep background daemon off.

## 3. Nothing Phone 3a

- Chip: Snapdragon 7s Gen 3 (1x A720 2.5GHz + 3x A720 2.4GHz + 4x A520 1.8GHz, Adreno 710)
- RAM / storage: 8GB (12GB/256GB variant also exists) / 128GB or 256GB
- Screen: 6.77in Flexible AMOLED 1080x2392, 120Hz
- Android: 15, Nothing OS, Battery: 5000 mAh
- Profile: `config/device-nothing-phone-3a.env`
- Build: `bash build-nothing3a.sh`
- Notes: LSE native (A720/A520), 8GB RAM is the most headroom of the
  three, daemon can be enabled if wanted. Mobile UI by default.

## Auto-build (GitHub Actions)

`.github/workflows/build-g40.yml` builds the G40 APK on push / manual run.
It could not be pushed via the GitHub API (403, workflow scope) or via
`git push` with the current OAuth token (refusing without `workflow` scope).
Add it via GitHub web: fork > `.github/workflows` > Add file > Create
new file `build-g40.yml`, paste `~/workspace/build-g40.yml`, commit.
Then Actions > Build G40 APK > Run workflow, download
`antigravity-g40-apk`. The same workflow builds the same APK for
Pixel 6a and Nothing Phone 3a - no separate binary is needed.

## Safety (all devices)

- Standard APK only, never the upstream region-bypass APK.
- Use a spare Google account first, test one small paper, check quota.
  Antigravity free quota is per Google account, ~2 papers/week at the
  rate seen on the main account (1 PDF = ~50% weekly quota).
- Skip Shizuku first. Verify SHA256SUMS.txt for any APK you did not build.
