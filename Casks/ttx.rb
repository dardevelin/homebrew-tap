cask "ttx" do
  version "0.1.0-alpha.2"
  sha256 "83214367944d3ceb54a757468a3f209e17fde58498bdde6e4fca1043bb107999"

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
    Then: ttx send PATH ADDR. Files arrive in the other machine's inbox.

    ttx keeps its config, identity, trusted peers and received files in
    ~/.config/ttx-graphen. Uninstalling, also with --zap, leaves them there.

    fonttools also installs a command named ttx; with both installed, the
    one first on your PATH runs, so uninstall one or call it by full path.
  EOS
end
