cask "quietax" do
  version "0.2.0"
  sha256 "b6e2a7740937c25e545af30cbefde5a2f34cc165e2f0de6b6a316fd2c82c9e03"

  url "https://github.com/maxchang3/QuietAX/releases/download/v#{version}/QuietAX-#{version}.dmg"
  name "QuietAX"
  desc "Hide the System & App Protection Override icon in the menu bar"
  homepage "https://github.com/maxchang3/QuietAX"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "QuietAX.app"

  uninstall quit: "me.maxchang.quietax"

  zap trash: [
    "~/Library/LaunchAgents/me.maxchang.quietax.plist",
    "~/Library/Preferences/me.maxchang.quietax.plist",
  ]
end
