cask "tomrade" do
  arch arm: "arm64", intel: "x64"

  version "0.35.0"
  sha256 arm:   "3ccb657f910e61e721021ac5d112a01780c84463cb795055fc50a39d71fb2c33",
         intel: "b1165284d1dc4f6b98e4e5ca9ebd2c2b7c023b40c5e175b1997b5f514bad81fa"

  url "https://download.tomrade.com/#{version}/Tomrade-#{version}-mac-#{arch}.dmg"
  name "Tomrade"
  desc "Local-first backlog workbench for you and your coding agents"
  homepage "https://tomrade.com/"

  livecheck do
    url "https://download.tomrade.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Tomrade.app"

  uninstall quit: "com.tomrade.desktop"

  # ~/Tomrade holds the person's own projects: never list it here.
  zap trash: [
    "~/Library/Application Support/Tomrade",
    "~/Library/Caches/@tomradedesktop-updater",
    "~/Library/Caches/com.tomrade.desktop",
    "~/Library/Caches/com.tomrade.desktop.ShipIt",
    "~/Library/HTTPStorages/com.tomrade.desktop",
    "~/Library/Preferences/ByHost/com.tomrade.desktop.ShipIt.*.plist",
    "~/Library/Preferences/com.tomrade.desktop.plist",
    "~/Library/Saved Application State/com.tomrade.desktop.savedState",
  ]
end
