# Pewpewarrows Homebrew Tap

Personal [Homebrew](https://brew.sh) tap.

## Usage

```sh
brew tap pewpewarrows/tap
brew install --cask <cask>
```

Or install without tapping first:

```sh
brew install --cask pewpewarrows/tap/<cask>
```

## Casks

| Cask | Description | Requirements |
| --- | --- | --- |
| [`toggl`](Casks/toggl.rb) | [Toggl](https://toggl.com/apps/desktop/mac) desktop app (the current app, not legacy Toggl Track): time tracker with menu bar timer, mini timer, and desktop widget. Updates itself. | macOS 13 (Ventura) or later |
| [`usbflux`](Casks/usbflux.rb) | [Corellium USBFlux](https://support.corellium.com/features/connect/usbflux): connects remote iOS devices as if they were attached locally over USB. Installs `USBFlux.app` and links `usbfluxd` and `usbfluxctl`. | macOS 14 (Sonoma) or later |

## License

[The Unlicense](LICENSE). Casks install third-party software under their own license.
