# archietype/homebrew-tap

Homebrew tap for **[Wurk](https://github.com/archietype/wurk)** — a tiny work journal for your terminal.

## Install

```bash
brew install archietype/tap/wurk
```

or

```bash
brew tap archietype/tap
brew install wurk
```

## What this tap contains

| Path | Role |
|------|------|
| `Formula/wurk.rb` | The Wurk formula |

Until the first tagged GitHub Release, the formula builds Wurk from source (requires Go). After `vX.Y.Z` is published, [GoReleaser](https://github.com/archietype/wurk/blob/main/.goreleaser.yaml) replaces this file with a bottled formula that downloads the matching macOS/Linux binary and checksum.

## Test

```bash
brew test archietype/tap/wurk
brew audit --strict archietype/tap/wurk
```

## How releases update this tap

1. A version tag is pushed on [archietype/wurk](https://github.com/archietype/wurk): `v1.0.0`
2. GitHub Actions runs GoReleaser
3. GoReleaser commits a new `Formula/wurk.rb` here (version, URLs, SHA-256)

That commit uses the `HOMEBREW_TAP_GITHUB_TOKEN` secret on the Wurk repository.

## License

The formula is MIT, same as Wurk.
