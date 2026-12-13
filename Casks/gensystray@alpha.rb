cask "gensystray@alpha" do
  version "3.0.0-alpha.4"
  sha256 "180d2672fb8e97a8743dc629861cc10806173f320ea2db8e07abc0708ec7abe5"

  url "https://github.com/dardevelin/gensystray/releases/download/v#{version}/GenSysTray-#{version}-macos.zip"
  name "GenSysTray"
  desc "System tray icon configured with a config file (v3 pre-release)"
  homepage "https://github.com/dardevelin/gensystray"

  conflicts_with cask: "gensystray"
  depends_on :macos

  app "GenSysTray.app"

  uninstall quit: "com.dbrasdasilva.gensystray"

  caveats <<~EOS
    This is a pre-release of gensystray 3. The stable version is the
    gensystray cask (2.6.0).

    It reads the same config as v2, ~/.config/gensystray/gensystray.cfg,
    and keeps nothing else: --zap leaves your config in place.
    Before you switch, see what v3 does differently for your config:
      /Applications/GenSysTray.app/Contents/MacOS/gensystray migrate

    The bundle ID changed to com.dbrasdasilva.gensystray, so add the app
    to System Settings > General > Login Items again.

    Release notes:
      https://github.com/dardevelin/gensystray/blob/v#{version}/docs/release-notes/v#{version}.md
  EOS
end
