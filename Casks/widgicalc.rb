cask "widgicalc" do
  version "1.2.1,25"
  sha256 "248a8a4c16aba74bcc03e8de93038e355ddeb45184e0048991b72848506e23ef"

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
