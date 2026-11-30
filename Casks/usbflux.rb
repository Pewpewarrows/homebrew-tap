cask "usbflux" do
  version "1.2.3,5648c71515afa73d9dc932675b6fe0a1b8f704ba"
  sha256 "999a3cc098bfd7dd08503dd013ea202956acd21d963b91d5a5beab0eb69e994a"

  url "https://support.corellium.com/files/USBFlux-#{version.csv.first}-#{version.csv.second}.dmg"
  name "USBFlux"
  desc "Connects remote iOS devices as if they were attached locally over USB"
  homepage "https://support.corellium.com/features/connect/usbflux"

  livecheck do
    url :homepage
    regex(/href=.*?USBFlux[._-]v?(\d+(?:\.\d+)+)[._-](\h+)\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on macos: :sonoma

  app "USBFlux.app"
  binary "#{appdir}/USBFlux.app/Contents/Resources/usbfluxd"
  binary "#{appdir}/USBFlux.app/Contents/Resources/usbfluxctl"

  uninstall quit: "com.corellium.USBFlux"

  zap trash: [
    "~/Library/Caches/com.corellium.USBFlux",
    "~/Library/HTTPStorages/com.corellium.USBFlux",
    "~/Library/Preferences/com.corellium.USBFlux.plist",
    "~/Library/Saved Application State/com.corellium.USBFlux.savedState",
  ]
end
