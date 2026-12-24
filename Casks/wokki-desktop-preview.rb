cask "wokki-desktop-preview" do
  version "0.79.2"
  sha256 "f24ccd447dda089d9cae12e4232657352dd50ce954f14ee7c6f7abecced5a38d"

  url "https://github.com/dardevelin/wokki-releases/releases/download/wokki-desktop-preview-v#{version}/Wokki-Desktop-Preview-#{version}.dmg"
  name "Wokki Preview"
  desc "Demo of Wokki's new desktop design, among pretend people"
  homepage "https://github.com/dardevelin/wokki-releases"

  livecheck do
    url :url
    regex(/^wokki-desktop-preview-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  depends_on macos: :golden_gate

  app "Wokki Preview.app"

  uninstall quit: "com.dbrasdasilva.wokki.mac.preview"

  zap trash: [
    "~/Library/Caches/com.dbrasdasilva.wokki.mac.preview",
    "~/Library/Preferences/com.dbrasdasilva.wokki.mac.preview.plist",
    "~/Library/Saved Application State/com.dbrasdasilva.wokki.mac.preview.savedState",
  ]

  caveats <<~EOS
    Wokki Preview is a demo: its people and servers are pretend, and it
    forgets everything when it quits. It installs beside Wokki.
    Updating: brew upgrade --cask wokki-desktop-preview.
  EOS
end
