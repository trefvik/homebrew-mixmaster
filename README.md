# Homebrew tap for Mixmaster

[Mixmaster](https://github.com/trefvik/Mixmaster) does mini-mastering of recorded DJ mixes on macOS.

```
brew install --cask trefvik/mixmaster/mixmaster
```

The app is not signed by Apple, so the cask removes the quarantine flag after installing, and macOS opens it without asking for approval. After that the app updates itself from its menu (Mixmaster → Check for Updates…), so `brew upgrade` leaves it alone.

To remove it, with its caches: `brew uninstall --zap mixmaster`.
