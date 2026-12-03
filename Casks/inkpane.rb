cask "inkpane" do
  version "0.14.9"
  sha256 "ad32090ff4104db9d479e2dbbcad188bbe12261e69e4a098bef5f517b7b61473"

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
