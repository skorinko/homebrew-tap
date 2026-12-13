cask "widgicalc" do
  version "1.2.0,24"
  sha256 "08ab986741b3935d8b9ebce33028b0f10d91c84089b06e491a5b418721e213ff"

  url "https://downloads.widgicalc.app/WidgiCalc-#{version.csv.first}-#{version.csv.second}.dmg"
  name "WidgiCalc"
  desc "Calculator that works inside a desktop widget, the menu bar and a window"
  homepage "https://widgicalc.app/"

  livecheck do
    url "https://widgicalc.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "WidgiCalc.app"

  zap trash: [
    "~/Library/Containers/ai.skorinko.calcwidget",
    "~/Library/Containers/ai.skorinko.calcwidget.Widget",
    "~/Library/Group Containers/82549G4XPG.ai.skorinko.calcwidget",
  ]
end
