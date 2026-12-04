class Clwokki < Formula
  desc "Voice and chat on Mumble servers from the terminal"
  homepage "https://github.com/dardevelin/clwokki-releases"
  version "0.33.0"
  license :cannot_represent

  depends_on :linux

  # Linux only (a Mac takes the cask): each architecture's archive.
  on_linux do
    on_intel do
      url "https://github.com/dardevelin/clwokki-releases/releases/download/clwokki-v0.33.0/clwokki-0.33.0-linux-x86_64.tar.gz"
      sha256 "5bff79e372b7f564eceda7679b939198bd9a633882bd410f7ac3f1b6b807dd24"
    end
    on_arm do
      url "https://github.com/dardevelin/clwokki-releases/releases/download/clwokki-v0.33.0/clwokki-0.33.0-linux-aarch64.tar.gz"
      sha256 "98a60de04c835be5798d25cf6afed211a48cdc6f00c6c1998f449393415c9f78"
    end
  end

  def install
    # The binary finds its sound packs beside it.
    libexec.install "clwokki", "WokkiKit_WokkiSounds.bundle"
    bin.install_symlink libexec/"clwokki"
    pkgshare.install "clwokki.service", "README.md", "LICENSES.md"
  end

  def caveats
    <<~EOS
      The clwokki daemon holds your connections; any clwokki command starts it.
      To keep it running as a user service: brew services start clwokki
      Updating: clwokki says when a newer one is out, with the command:
      brew upgrade clwokki, then clwokki restart (or brew services restart clwokki).
      Sound needs libpulse (PulseAudio or PipeWire's pulse), the keyring libsecret:
      clwokki doctor says what this machine has.
    EOS
  end

  service do
    run [opt_bin/"clwokki", "daemon"]
    keep_alive crashed: true
    log_path var/"log/clwokki.log"
    error_log_path var/"log/clwokki.log"
  end

  test do
    assert_match "clwokki #{version}", shell_output("#{bin}/clwokki --version")
  end
end
