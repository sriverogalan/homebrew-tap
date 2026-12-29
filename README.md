# homebrew-tap

Homebrew tap for [Zashot](https://github.com/sriverogalan/better-screenshoot), called Better Screenshoot before.

## Install

```sh
brew install --cask sriverogalan/tap/zashot
```

## Update

```sh
brew update && brew upgrade --cask zashot
```

If you installed `better-screenshoot`, `cask_renames.json` tells Homebrew its new name. You do not have to install it again.

## Releases

A release of the app starts `.github/workflows/update-cask.yml`, which writes `Casks/zashot.rb`. By hand, with the version and the checksum of the DMG:

```sh
APP=Zashot VERSION=X.Y.Z SHA256_ARM=... python3 .github/update_cask.py
```
