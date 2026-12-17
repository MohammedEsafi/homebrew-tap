# Homebrew tap

Casks for apps by Mohammed Esafi.

## Tunnels

A macOS menu bar app for ssh port forwards:
[MohammedEsafi/tunnels](https://github.com/MohammedEsafi/tunnels).

```bash
brew install --cask mohammedesafi/tap/tunnels
```

Update with `brew upgrade --cask tunnels`; remove with
`brew uninstall --cask tunnels` (add `--zap` to delete its settings too).

The build is signed ad hoc, not notarized, so the cask clears the download's
quarantine flag after installing. Read `Casks/tunnels.rb` before installing
if that matters to you.

## How the cask stays current

`.github/workflows/update.yml` sets the cask's version and checksum from the
latest Tunnels release. The Tunnels release workflow triggers it; it also
runs once a day and can be run by hand from the Actions tab.
