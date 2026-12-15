cask "ttx" do
  version "0.1.0-alpha.1"
  sha256 "148322dbd7deac62f6f19634dcc0832e4be7bb09fb57ce782651c37569e08c54"

  url "https://github.com/dardevelin/ttx-releases/releases/download/v#{version}/ttx-#{version}-macos.zip"
  name "ttx"
  desc "Move files between your own machines on the local network, fast"
  homepage "https://github.com/dardevelin/ttx-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  binary "ttx"

  caveats <<~EOS
    ttx is in alpha: commands and settings may change before 1.0, so use the
    same version on every machine. Updating: brew upgrade --cask ttx.
    ttx is one command (Developer ID signed and notarized, arm64 and Intel).
    Start the agent with: ttx serve
    Pair two machines: ttx pair on one, then the code it shows on the other.
    Then: ttx send PATH ADDR. Files arrive in the other machine's inbox.

    ttx keeps its config, identity, trusted peers and received files in
    ~/.config/ttx-graphen. Uninstalling, also with --zap, leaves them there.

    fonttools also installs a command named ttx; with both installed, the
    one first on your PATH runs, so uninstall one or call it by full path.
  EOS
end
