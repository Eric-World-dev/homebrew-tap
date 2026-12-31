# Eric-World-dev Homebrew Tap

Official Homebrew tap for [WebSite Locker](https://websitelocker.app/macos) — a local-offline website, short-video, and app blocker for macOS 13+ with an attention ledger. Built and maintained by a solo developer.

## Install

```sh
brew tap Eric-World-dev/tap
brew install --cask websitelocker
```

Or in a single command:

```sh
brew install --cask Eric-World-dev/tap/websitelocker
```

## Upgrade

The app ships with its own in-app updater, so it keeps itself current. To update via Homebrew instead:

```sh
brew update && brew upgrade --cask websitelocker
```

## Uninstall

```sh
brew uninstall --cask websitelocker
brew untap Eric-World-dev/tap
```

## Notes

- The cask tracks the official DMG published at <https://websitelocker.app/macos>.
- Version and SHA-256 are pinned to the exact artifact published by `/api/macos-meta`; `brew livecheck` works out of the box.
