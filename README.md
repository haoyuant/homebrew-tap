# Tomrade's Homebrew tap

Installs [Tomrade](https://tomrade.com) on macOS 12 or later, Apple silicon or Intel:

```sh
brew install haoyuant/tap/tomrade
```

| To | Run |
|---|---|
| Have Homebrew manage a Tomrade you already installed | `brew install --cask --adopt haoyuant/tap/tomrade` |
| Update | `brew upgrade tomrade`, or let the app update itself |
| Uninstall | `brew uninstall tomrade` |
| Uninstall, with its settings and caches | `brew uninstall --zap tomrade` |

Your projects in `~/Tomrade` stay in every case.

The cask follows [Tomrade's stable releases](https://github.com/haoyuant/tomrade/releases) by itself, within a few hours (`.github/workflows/update.yml`). Report problems with the app at [haoyuant/tomrade](https://github.com/haoyuant/tomrade/issues).
