class Gshape < Formula
  desc "Make and check Rust projects in the Graphen shape"
  homepage "https://github.com/dardevelin/gshape-releases"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dardevelin/gshape-releases/releases/download/v0.1.0/gshape-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9fe16ab098c17cb74815ceca9beb6d2b13c603cf98c2989666ab881c2ce3156e"
    end
    on_intel do
      url "https://github.com/dardevelin/gshape-releases/releases/download/v0.1.0/gshape-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "2b7e981ff7c4418b69bdbb43df536dccb348f652365abab032c48509f0a7f96e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dardevelin/gshape-releases/releases/download/v0.1.0/gshape-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "937287f8bfbdc8bb099cc257c92076c1e00d37332f855b7c299da056d15598ed"
    end
    on_intel do
      url "https://github.com/dardevelin/gshape-releases/releases/download/v0.1.0/gshape-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd96b0006b69100e751d5e6a3481310445bb0201fd4893cc27a1299cb5cd723f"
    end
  end

  def install
    bin.install "gshape"
  end

  def caveats
    <<~EOS
      gshape needs cargo in your PATH for `add` and `check`.
    EOS
  end

  test do
    assert_match "gshape #{version}", shell_output("#{bin}/gshape --version")
    system bin/"gshape", "new", "my-app"
    assert_path_exists testpath/"my-app/Cargo.toml"
  end
end
