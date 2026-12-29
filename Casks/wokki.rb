cask "wokki" do
  version "0.161.1"
  sha256 "88cb10c8fcd3c5bfc04fffbb2715381723b05bd5ad85372e7bf5fc50f8768083"

  url "https://github.com/dardevelin/wokki-releases/releases/download/wokki-mac-v#{version}/Wokki-Mac-#{version}.dmg"
  name "Wokki"
  desc "Chat and voice on Mumble servers, with private messages between Wokkis"
  homepage "https://github.com/dardevelin/wokki-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Wokki.app"

  uninstall quit: "com.dbrasdasilva.wokki.mac"

  zap trash: [
    "~/Library/Application Support/Wokki",
    "~/Library/Caches/com.dbrasdasilva.wokki.mac",
    "~/Library/Preferences/com.dbrasdasilva.wokki.mac.plist",
    "~/Library/Saved Application State/com.dbrasdasilva.wokki.mac.savedState",
  ]

  caveats <<~EOS
    Wokki asks for the microphone when you set it up, or the first time you
    talk, and for the camera the first time you turn it on.
    Your identities (keys and certificates) stay in your login keychain,
    also after an uninstall with --zap.
    Updating: brew upgrade --cask wokki.
  EOS
end
