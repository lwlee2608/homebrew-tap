# homebrew-tap
Homebrew tap for lwlee2608 tools

## Marker (macOS)

```sh
brew install --cask lwlee2608/tap/marker
marker README.md
```

## Tokentop (macOS and Linux)

```sh
brew install --cask lwlee2608/tap/tokentop
```

## Automatic updates

[Update Marker](https://github.com/lwlee2608/homebrew-tap/actions/workflows/update-marker.yml)
and [Update Tokentop](https://github.com/lwlee2608/homebrew-tap/actions/workflows/update-tokentop.yml)
check the latest stable release when the project’s release workflow succeeds.
Use **Run workflow** to retry a check. The GitHub App triggers the check.
Only the tap’s own `GITHUB_TOKEN` writes the cask.
