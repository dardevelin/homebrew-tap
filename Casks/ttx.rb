cask "ttx" do
  version "0.1.0-alpha.3"
  sha256 "b1ce7dc74f2f28cf434d886086c008e43dbea91d5aae01c7d963608fd0b39f57"

  url "https://github.com/dardevelin/ttx-releases/releases/download/v#{version}/ttx-#{version}-macos.zip"
  name "ttx"
  desc "Move files between your own machines on the local network, fast"
  homepage "https://github.com/dardevelin/ttx-releases"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:alpha|beta|rc)\.\d+)?)$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "ttx.app"
  binary "#{appdir}/ttx.app/Contents/MacOS/ttx"

  caveats <<~EOS
    ttx is in alpha: commands and settings may change before 1.0, so use the
    same version on every machine. Updating: brew upgrade --cask ttx.
    The ttx command lives in /Applications/ttx.app (Developer ID signed and
    notarized, arm64 and Intel); the cask links it onto your PATH.
    Start the agent with: ttx serve
    Pair two machines: ttx pair on one, then the code it shows on the other.
    Then: ttx send PATH NAME. Files arrive in the other machine's inbox.

    Settings: ~/.config/ttx/config.toml (ttx config set KEY VALUE).
    Identity, trusted machines and received files: ~/.local/state/ttx.
    Coming from alpha.2 (which used ~/.config/ttx-graphen): pair again once.
    Uninstalling, also with --zap, leaves these folders in place.

    fonttools also installs a command named ttx; with both installed, the
    one first on your PATH runs, so uninstall one or call it by full path.
  EOS
end
