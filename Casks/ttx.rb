cask "ttx" do
  version "0.1.0-alpha.6"
  sha256 "4e083a0c1ec768d98c38401ed2f3619efa144b8e93ea7253bc2b4040492a2fa4"

  url "https://github.com/dardevelin/ttx-releases/releases/download/v#{version}/ttx-#{version}-macos.zip"
  name "ttx"
  desc "Move files between your own machines on the local network, fast"
  homepage "https://github.com/dardevelin/ttx-releases"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:alpha|beta|rc)\.\d+)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "ttx.app"
  binary "#{appdir}/ttx.app/Contents/Helpers/ttx"

  uninstall quit: "com.dbrasdasilva.ttx"

  caveats <<~EOS
    ttx is in alpha: commands and settings may change before 1.0, so use the
    same version on every machine. Updating: brew upgrade --cask ttx.
    ttx.app is the menu bar app: open it once and it starts the agent, shows
    your machines and pairs new ones. It carries the ttx command, which the
    cask links onto your PATH (Developer ID signed and notarized, arm64 and
    Intel). Without the app, start the agent with: ttx serve
    Pair two machines: ttx pair on one, then the code it shows on the other.
    Then: ttx send PATH NAME. Files arrive in the other machine's inbox.

    Settings: ~/.config/ttx/config.toml (ttx config set KEY VALUE).
    Identity, trusted machines and received files: ~/.local/state/ttx.
    Uninstalling, also with --zap, leaves these folders in place.

    fonttools also installs a command named ttx; with both installed, the
    one first on your PATH runs, so uninstall one or call it by full path.
  EOS
end
