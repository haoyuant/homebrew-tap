cask "tomrade" do
  arch arm: "arm64", intel: "x64"

  version "0.34.0"
  sha256 arm:   "0ff563e60086c8adc4e530b04cbdda27099be59081a110df4af8c293150f0c0b",
         intel: "668569ca0f1d2f13e5621e6ec5f60419973f749e080d0d36fc8b187028720680"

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
