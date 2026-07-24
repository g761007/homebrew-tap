# homebrew-tap

The Homebrew tap for [xscaffold](https://github.com/g761007/xcode-project-scaffold):

```bash
brew install g761007/tap/xscaffold
```

The formula depends on `xcodegen`, which xscaffold runs at generation time.
CocoaPods is deliberately not a dependency — only configurations that choose it
need it, and `xscaffold doctor` says so when they do.

## Bumping the formula for a release

Each release of xscaffold ships
`xscaffold-<tag>-macos-universal.tar.gz` and a `.sha256` next to it. To point
the formula at a new release:

1. In `Formula/xscaffold.rb`, update the `url` to the new tag.
2. Replace `sha256` with the value from the release's `.sha256` asset:

   ```bash
   curl -sL https://github.com/g761007/xcode-project-scaffold/releases/download/vX.Y.Z/xscaffold-vX.Y.Z-macos-universal.tar.gz.sha256
   ```

3. Verify locally, then push:

   ```bash
   brew reinstall --build-from-source Formula/xscaffold.rb 2>/dev/null || brew reinstall g761007/tap/xscaffold
   xscaffold --version   # must print X.Y.Z
   brew test g761007/tap/xscaffold
   ```

Automating this from the release workflow needs a cross-repository token; until
that exists, the bump is these three steps.
