# Homebrew Tap

Custom Homebrew casks and formulae for macOS.

## Strata (Desktop App)

Requires an Apple Silicon Mac (M1 or newer) running macOS 15 (Sequoia) or later.
Intel Macs are not supported.

```sh
brew install --cask dema501/tap/strata
open /Applications/Strata.app
```

If Homebrew asks you to trust the cask, run
`brew trust --cask dema501/tap/strata`, then repeat the install command.

The cask downloads the signed and notarized Apple Silicon DMG from
[Strata releases](https://github.com/Niko1221/Strata/releases), verified with
SHA-256. See the [Strata Mac guide](https://github.com/Niko1221/Strata/blob/main/docs/MAC.md)
for memory requirements and Metal engine details.

Strata also supports built-in updates via its Settings screen. To update with
Homebrew instead, quit Strata, run
`brew upgrade --cask --greedy dema501/tap/strata`, then reopen it.

If Strata is already installed manually, keep using its built-in updates or use
`brew install --cask --adopt dema501/tap/strata` to adopt an identical copy.
Homebrew will refuse to adopt a different version. Do not use `--force`.

## Uninstall

Quit Strata, then run:

```sh
brew uninstall --cask dema501/tap/strata
```

Your chats, settings, engine components, and downloaded models are kept. Add
`--zap` only if you also want to delete Strata's app state, caches, preferences,
and `~/.local/share/strata` / `~/.strata` directories. Downloaded model folders
(such as `~/Documents/Strata/Models`) are never removed automatically.

## Strata CLI

Installs the standalone `strata` terminal CLI (`strata launch`, `strata connect`, etc.) with its bundled Python runtime, without running `install.sh`. Requires Apple Silicon and macOS 15 (Sequoia) or later.

```sh
brew install dema501/tap/strata-cli
strata --version
strata connect
```

To upgrade or uninstall:

```sh
brew upgrade dema501/tap/strata-cli
brew uninstall dema501/tap/strata-cli
```

## License

Cask definitions and this documentation are available under the
[0BSD license](LICENSE). Applications retain their own licenses.
