cask "toggl" do
  arch arm: "arm64", intel: "x64"

  version "1.39.2"
  sha256 arm:   "652a39ffe5de823a2b2844a63799e3657d8f719cc065b5d1eb0977321a9a66da",
         intel: "b6b683b70789462b6a72946afcd6058a9563e3636580aacd946042e5623dc302"

  url "https://toggl.com/toggl/desktop/downloads/Toggl-#{version}-#{arch}-mac.zip"
  name "Toggl"
  desc "Time tracker"
  homepage "https://toggl.com/apps/desktop/mac"

  livecheck do
    url "https://toggl.com/toggl/desktop/downloads/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Toggl.app"

  uninstall quit: "com.toggl.focus.desktop"

  zap trash: [
    "~/Library/Application Support/Toggl",
    "~/Library/Caches/@togglfocusdesktop-updater",
    "~/Library/Caches/com.toggl.focus.desktop",
    "~/Library/Caches/com.toggl.focus.desktop.ShipIt",
    "~/Library/Containers/com.toggl.focus.desktop.widget",
    "~/Library/Group Containers/B227VTMZ94.com.toggl.focus.desktop",
    "~/Library/HTTPStorages/com.toggl.focus.desktop",
    "~/Library/Logs/Toggl",
    "~/Library/Preferences/com.toggl.focus.desktop.plist",
    "~/Library/Saved Application State/com.toggl.focus.desktop.savedState",
  ]
end
