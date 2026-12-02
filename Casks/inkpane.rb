cask "inkpane" do
  version "0.14.7"
  sha256 "d82af060f45fa36185914073b3db553239c5a3c49bcd7d7891de382d84c3f48e"

  url "https://downloads.inkpane.app/inkpane/Inkpane-#{version}.dmg"
  name "Inkpane"
  desc "Screenshots, annotations and screen recordings your AI agents can see"
  homepage "https://inkpane.app/"

  livecheck do
    url "https://downloads.inkpane.app/inkpane/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Inkpane.app"

  uninstall quit: "app.inkpane.Inkpane"

  zap trash: [
    "~/Library/Application Support/app.inkpane.Inkpane",
    "~/Library/Caches/app.inkpane.Inkpane",
    "~/Library/HTTPStorages/app.inkpane.Inkpane",
    "~/Library/Preferences/app.inkpane.Inkpane.plist",
    "~/Library/Saved Application State/app.inkpane.Inkpane.savedState",
    "~/Library/WebKit/app.inkpane.Inkpane",
  ]
end
