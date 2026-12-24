# Divevsshia — Android game project

This repository is being prepared to turn the supplied game assets into an Android application.

## Current status

- [x] GitHub write access verified.
- [x] Initial asset inventory documented.
- [ ] Import the complete original asset archive (1,150 files; ZIP archive about 109.7 MB).
- [ ] Identify the original game/runtime and asset loading contract.
- [ ] Create the Android project and integrate the game runtime.
- [ ] Build, install, and test a debug APK.
- [ ] Configure a signed release APK.

## Asset archive

The source archive is named `assets.zip`. It contains 1,150 files, approximately 154.3 MB uncompressed. GitHub's normal single-file upload limit makes the current archive unsuitable as one ordinary Git blob. The asset directory should be imported with Git LFS or split into appropriately sized tracked files; do not silently omit assets.

See [asset analysis](docs/game_assets_analysis_report.md) and [Android build plan](docs/ANDROID_BUILD_PLAN.md).

## Important

No APK has been built yet. The repository currently contains project documentation only; the original game files must be imported before implementation can be validated.
