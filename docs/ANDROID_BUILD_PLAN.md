# Android port — implementation plan

## 1. Source inventory

The supplied ZIP contains 1,150 files (about 109.7 MB compressed and 154.3 MB uncompressed). Observed formats include PNG, atlas, JSON, XML, Lua, GLSL fragment/vertex shaders, CSV, strings, properties, DAT, TMX and plist.

Main asset areas:
- `assets/data/`: gameplay data, quests, arena definitions, tables and rules.
- `assets/images-hd/gfx/`: sprites, atlases, environment art, units, UI and cinematic images.
- `assets/lua/`: interaction scripts.
- `assets/shaders/`: graphics shaders.
- `assets/l10n/`: localization.

## 2. Import strategy

The ZIP is larger than GitHub's 100 MB per-file ordinary Git limit. Recommended:
1. Keep the original ZIP as an archival artifact outside normal Git history, or split it into smaller chunks if an archive copy is needed.
2. Track extracted source assets with Git LFS where appropriate, especially large binary textures and data files.
3. Preserve all relative paths and filenames exactly.
4. Verify imported file count and hashes against the source archive before building.

## 3. Runtime identification — required before choosing a port

Do not assume that these assets are a standalone game. Inspect:
- JSON/XML/Lua schemas and cross-file references.
- atlas metadata and texture naming.
- shader compatibility and rendering assumptions.
- the `level.dat` binary format.
- any bundled scripts or launch/configuration files.

The available archive appears to contain game content and scripts, not a complete Android application project or a confirmed engine source tree.

## 4. Android architecture decision

Choose the implementation only after runtime identification:
- If the original runtime is available and compatible, embed or port it.
- If only data/assets are available, implement a compatible runtime and content loader.
- Use a native Android shell (Kotlin/Java) with an appropriate rendering surface; avoid committing to WebView unless source inspection proves it is suitable.

## 5. Validation gates

- Asset inventory count and SHA-256 manifest match.
- All referenced textures/atlases and data files resolve.
- Main menu loads.
- A representative level loads and renders.
- Input, audio, save/load and localization are tested where present.
- Build a debug APK and test installation on an Android device.
- Only then create a signed release APK.

## 6. Current blocker

The source ZIP is present in the working conversation environment but cannot be transferred as a 110 MB binary through the currently available GitHub connector actions. The connector can write text files, but it does not expose a local-file/binary upload action. Full asset import therefore requires Git/Git LFS from a machine with the archive, or another binary-capable upload route.
