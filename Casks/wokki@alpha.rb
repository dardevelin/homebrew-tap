cask "wokki@alpha" do
  version "0.129.0"
  sha256 "3c69d49e591630971f7bdf1fb18836395b357fc3d204f689d4b85155de341909"

  url "https://github.com/dardevelin/wokki-releases/releases/download/wokki-alpha-v#{version}/Wokki-Alpha-#{version}.dmg"
  name "Wokki Alpha"
  desc "Early version of the new Wokki, chat and voice on Mumble servers"
  homepage "https://github.com/dardevelin/wokki-releases"

  livecheck do
    url :url
    regex(/^wokki-alpha-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Wokki Alpha.app"

  uninstall quit: "com.dbrasdasilva.wokki.mac.alpha"

  zap trash: [
    "~/Library/Application Support/com.dbrasdasilva.wokki.mac.alpha",
    "~/Library/Caches/com.dbrasdasilva.wokki.mac.alpha",
    "~/Library/Preferences/com.dbrasdasilva.wokki.mac.alpha.plist",
    "~/Library/Saved Application State/com.dbrasdasilva.wokki.mac.alpha.savedState",
  ]

  caveats <<~EOS
    Wokki Alpha is an early version for testers. It installs beside Wokki,
    with its own servers, settings and keys.
    It asks for the microphone when you set it up, or the first time you talk.
    Your identities (keys and certificates) stay in your login keychain,
    also after an uninstall with --zap.
    Updating: brew upgrade --cask wokki@alpha.
  EOS
end
