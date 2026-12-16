cask "quietax" do
  version "0.0.1"
  sha256 "8418c3abc9c656ebabae217e299d7d007812396ec972679bd0100f18e6555347"

  url "https://github.com/maxchang3/QuietAX/releases/download/v#{version}/QuietAX-#{version}.dmg"
  name "QuietAX"
  desc "Hide the System & App Protection Override icon in the menu bar"
  homepage "https://github.com/maxchang3/QuietAX"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "QuietAX.app"

  uninstall quit: "me.maxchang.quietax"

  zap trash: [
    "~/Library/LaunchAgents/me.maxchang.quietax.plist",
    "~/Library/Preferences/me.maxchang.quietax.plist",
  ]
end
