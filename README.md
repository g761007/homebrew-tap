# homebrew-tap

The Homebrew tap for [xscaffold](https://github.com/g761007/xcode-project-scaffold):

```bash
brew install g761007/tap/xscaffold
```

The formula depends on `xcodegen`, which xscaffold runs at generation time.
CocoaPods is deliberately not a dependency — only configurations that choose it
need it, and `xscaffold doctor` says so when they do.

It also has the cask for [Trident](https://github.com/g761007/trident-ios), a Mac app that installs Xcode builds on several iPhones and iPads at once: `brew install --cask g761007/tap/trident-ios`

## Bumping the formula

Nothing to do. [`.github/workflows/bump.yml`](.github/workflows/bump.yml) checks
hourly for a new release of xscaffold and commits the bump itself.

It runs here rather than in the release workflow over in the tool's repository
because a workflow's built-in token can only write to its own repository —
pushing this formula from there would need a cross-repository personal access
token to create and rotate. Polling from this side needs no secret: reading a
public repository's releases is unauthenticated, and the token that commits is
this repository's own.

Two things it does that the manual steps left to whoever was doing them:

- **Release candidates are skipped.** It reads GitHub's `releases/latest`, which
  is defined to ignore pre-releases, so a `v1.0.0-rc.1` never reaches
  `brew install`.
- **The formula is installed before the bump is committed.** `brew install`
  from the rewritten file, then `xscaffold --version` against the version the
  formula claims, then `brew test`. A formula that cannot install never reaches
  anyone.

To bump immediately instead of waiting for the hour, run the workflow from the
Actions tab (`workflow_dispatch`). If it ever needs doing by hand:
`url` and `sha256` in `Formula/xscaffold.rb` are the only two lines, and the
checksum is the release's own `.sha256` asset.

### The one way this can go quiet

GitHub disables a scheduled workflow in a public repository after **60 days
with no repository activity**. Each bump is a commit, so a release every couple
of months keeps the schedule alive on its own — but a gap longer than that
switches it off, and the symptom is the same silent one this workflow exists to
remove: `brew install` quietly keeps handing out the old version.

If a release has shipped and the formula has not moved, check the Actions tab
first. Re-enabling is a button there, and `workflow_dispatch` does the bump
straight away.
