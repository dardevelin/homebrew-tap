class Ttx < Formula
  desc "Move files between your own machines on the local network, fast"
  homepage "https://github.com/dardevelin/ttx-releases"
  version "0.1.0-alpha.11"
  license :cannot_represent

  depends_on :linux

  # Linux only (a Mac takes the cask): each architecture's static binary.
  on_linux do
    on_intel do
      url "https://github.com/dardevelin/ttx-releases/releases/download/v0.1.0-alpha.11/ttx-0.1.0-alpha.11-linux-x86_64.tar.gz"
      sha256 "b86a08d9682afe9ad79f65a79270c16f307dbb6fa0360b50dde746a6ae8b4b00"
    end
    on_arm do
      url "https://github.com/dardevelin/ttx-releases/releases/download/v0.1.0-alpha.11/ttx-0.1.0-alpha.11-linux-aarch64.tar.gz"
      sha256 "c0b915701704830b947aa9ce242b1e38166373ef4b442278760168111cc36c46"
    end
  end

  conflicts_with "fonttools", because: "both install a `ttx` command"

  def install
    bin.install "ttx"
  end

  def caveats
    <<~EOS
      ttx is in alpha: commands and settings may change before 1.0, so use the
      same version on every machine. Updating: brew upgrade ttx.
      Start the agent with: ttx serve
      Pair two machines: ttx pair on one, then the code it shows on the other.
      Then: ttx send PATH NAME. Files arrive in the other machine's inbox.
      Settings: ~/.config/ttx/config.toml (ttx config set KEY VALUE).
      Identity, trusted machines and received files: ~/.local/state/ttx.
      Uninstalling leaves these folders in place.
    EOS
  end

  test do
    assert_match "ttx #{version}", shell_output("#{bin}/ttx version")
  end
end
