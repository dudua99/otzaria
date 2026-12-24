# r24-assets — files that ship with the app and nobody uses

Read notes/round24.md first (dead code rules: proof from history, plugins SDK, docs).

1. List every asset and font that `pubspec.yaml` puts in the bundle (assets/, fonts/, shaders, packages) with its size, and every native library / data file added by the build hooks and installers (Windows, Linux, macOS, Android). Total size and the 30 biggest.
2. For each file of ours: who loads it? Search the exact path, the file name, the directory prefix (`rootBundle.load('assets/x/$name')`), names stored in JSON/DB, CSS/HTML in assets, the plugins SDK (`docs/plugin-sdk`, plugins may ask for a font by name), tests, `.github`, installers.
3. A file without a user: name the commit that removed the last use, or say it never had one. Same bytes twice (sha256) → also a candidate.
4. Images far bigger than they are shown (e.g. 2048 px shown at 64 px) → report size only; do not convert (needs a visual check by the coordinator).
5. Branch `refactor/unused-assets-r24-assets`: delete only files with full proof. Test: the bundle list test if one exists; otherwise a test that every path in a `const` asset reference exists and every bundled file of ours has a user (only if it is simple and not brittle).
pubspec.yaml may change only in the asset list (this unit is the exception to "no pubspec changes"); pubspec.lock must not change.
Report the saved MB per platform (compressed installer size if you can build it, otherwise raw + zstd estimate). Result prbody/r24-assets-fix.
