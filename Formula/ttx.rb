class Ttx < Formula
  desc "Move files between your own machines on the local network, fast"
  homepage "https://github.com/dardevelin/ttx-releases"
  version "0.1.0-alpha.2"
  license :cannot_represent

  depends_on :linux

  # Linux only (a Mac takes the cask): each architecture's static binary.
  on_linux do
    on_intel do
      url "https://github.com/dardevelin/ttx-releases/releases/download/v0.1.0-alpha.2/ttx-0.1.0-alpha.2-linux-x86_64.tar.gz"
      sha256 "5d3f7e73c82d884e98ac3935486f100e798afb7eabd26b00a87e8fe19e896cd7"
    end
    on_arm do
      url "https://github.com/dardevelin/ttx-releases/releases/download/v0.1.0-alpha.2/ttx-0.1.0-alpha.2-linux-aarch64.tar.gz"
      sha256 "9d556ff6ad9244f0aa25e18127e1e397158bec86cbfd0fb0e6c7832f27bb7881"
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
      Then: ttx send PATH ADDR. Files arrive in the other machine's inbox.
      ttx keeps its config, identity, trusted peers and received files in
      ~/.config/ttx-graphen; uninstalling leaves them there.
    EOS
  end

  test do
    assert_match "ttx #{version}", shell_output("#{bin}/ttx version")
  end
end
