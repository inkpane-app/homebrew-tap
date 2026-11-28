cask "inkpane" do
  version "0.14.1"
  sha256 "60e225f8261710d6796662eb6521a5cbc1dfb7f2dc84a2fbee48f69c324bcb75"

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
