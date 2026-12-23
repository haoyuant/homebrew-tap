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
| Uninstall, with all its app data: settings, sign-in, accounts, caches | `brew uninstall --zap tomrade` |

Your projects in `~/Tomrade` stay in every case.

Before updating or uninstalling, let agent runs finish and quit Tomrade: Homebrew asks a running app to quit, but goes on after a few seconds even if Tomrade is still asking you about a run. Before uninstalling, also turn off the `tomrade` command in Settings › Sessions, which removes it from your shell.

The cask follows [Tomrade's stable releases](https://github.com/haoyuant/tomrade/releases) by itself, within a few hours (`.github/workflows/update.yml`). Report problems with the app at [haoyuant/tomrade](https://github.com/haoyuant/tomrade/issues).
