cask "wokki" do
  version "0.76.0"
  sha256 "5fecb22abd59ead331da1b19cf3183fd3dba005432a996435d8fc7ee6cabfdb5"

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
