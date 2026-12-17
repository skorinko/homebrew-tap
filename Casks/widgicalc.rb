cask "widgicalc" do
  version "1.2.2,26"
  sha256 "54beada6470df4ec3b8e85f286132f438860d1c97ae735c1d48b36140de67692"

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
