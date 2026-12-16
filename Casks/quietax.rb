cask "quietax" do
  version "0.1.1"
  sha256 "b7d839ff8dea51b4c1bf7171c159f18796ac59e22e510ddb4e1f9259e53a8026"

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
