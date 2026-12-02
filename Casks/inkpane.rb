cask "inkpane" do
  version "0.14.8"
  sha256 "6c0bec76f23d8879f140b9590e4f6e37e3e6108ab7dd98cf46d07caffda6572a"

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
