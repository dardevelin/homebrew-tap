cask "wokki" do
  version "0.70.0"
  sha256 "741c039a2390a102f4de7bdeabe205ab5a7057aa633e8256284014b355761093"

  url "https://github.com/dardevelin/wokki-releases/releases/download/wokki-mac-v#{version}/Wokki-Mac-#{version}.dmg"
  name "Wokki"
  desc "Chat and voice on Mumble servers, with private messages between Wokkis"
  homepage "https://github.com/dardevelin/wokki-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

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
    Wokki asks for the microphone the first time you talk.
    Your identities (keys and certificates) stay in your login keychain,
    also after an uninstall with --zap.
    Updating: brew upgrade --cask wokki.
  EOS
end
