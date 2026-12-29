# dardevelin's Homebrew tap

The tools I make, in one tap:

```sh
brew tap dardevelin/tap
```

Then install any of them by name, or skip the tap step and use the full name.

| Tool | What it is | Install |
|------|------------|---------|
| [clwokki](https://github.com/dardevelin/clwokki-releases) | Voice and chat on Mumble servers from the terminal, a status bar and the Mac's menu bar | macOS: `brew install --cask dardevelin/tap/clwokki`<br>Linux: `brew install dardevelin/tap/clwokki` |
| [gensystray](https://github.com/dardevelin/gensystray) | A system tray icon configured with a config file | `brew install --cask dardevelin/tap/gensystray` |
| [gensystray 3 (pre-release)](https://github.com/dardevelin/gensystray/releases) | gensystray 3, rewritten in Rust; reads the same config. Install it instead of `gensystray`, not next to it | `brew install --cask dardevelin/tap/gensystray@alpha` |
| [domain-probe](https://github.com/dardevelin/domain-probe) | Fast, thorough domain intelligence from the terminal | `brew install dardevelin/tap/domain-probe` |
| [gshape](https://github.com/dardevelin/gshape-releases) | Make and check Rust projects in the Graphen shape | `brew install dardevelin/tap/gshape` |
| [ARCSessions](https://github.com/dardevelin/arcsessions-releases) | Route, mix and record the audio of each app, with a virtual microphone | `brew install --cask dardevelin/tap/arcsessions` |
| [ttx](https://github.com/dardevelin/ttx-releases) | (alpha) Move files between your own machines on the local network, fast; pair by code, send over TLS | macOS: `brew install --cask dardevelin/tap/ttx`<br>Linux: `brew install dardevelin/tap/ttx` |
| [Wokki](https://github.com/dardevelin/wokki-releases) | Chat and voice on Mumble servers, with private messages between Wokkis (macOS 27 or later) | `brew install --cask dardevelin/tap/wokki` |

Upgrading: `brew upgrade`, or one tool, for example `brew upgrade --cask clwokki`.

## clwokki

- **macOS 27 or later**: the cask installs `/Applications/clwokki.app`
  (Developer ID signed and notarized) and the `clwokki` command.
- **Linux** (glibc 2.35 or later), x86_64 or aarch64, with Homebrew on
  Linux: the formula. `brew services start clwokki` keeps its daemon running.

clwokki looks for a newer release once a day, and when its terminal UI or
menu bar opens. When one is out, it tells you the command to run
(`brew upgrade --cask clwokki`, or `brew upgrade clwokki` on Linux). Then
`clwokki restart` puts a running daemon on the new version. Releases, and
what's new in each, are on
[dardevelin/clwokki-releases](https://github.com/dardevelin/clwokki-releases/releases).

Installed clwokki from `dardevelin/wokki`, its first tap? It moved here:
`brew trust --cask dardevelin/tap/clwokki`, then `brew update` (or, if brew
already said it moved, `brew reinstall --cask dardevelin/tap/clwokki`),
then `brew untap dardevelin/wokki`.


## ARCSessions

- **macOS 14.2 or later**, Apple silicon and Intel: the cask installs
  `/Applications/ARCSessions.app` (Developer ID signed and notarized).
- **ARC Mic** (a microphone other apps can use) and **ARC Speakers** are
  optional. Install them from ARCSessions: Settings › Microphone › Install
  (one administrator password). Remove them there before
  `brew uninstall --cask arcsessions`: Homebrew doesn't.
- Your sessions in `~/.arcsessions` are kept, also with `--zap`.

Upgrading: `brew upgrade --cask arcsessions`. Already installed it from a
DMG? `brew install --cask --force dardevelin/tap/arcsessions` lets Homebrew
take it over; your permissions and sessions stay. Releases, and what's new
in each, are on
[dardevelin/arcsessions-releases](https://github.com/dardevelin/arcsessions-releases/releases).
