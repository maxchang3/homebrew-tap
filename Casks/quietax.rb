cask "quietax" do
  version "0.0.1"
  sha256 "7b997a1142d2e16daa19f0223ae70ef3448684d087259501f8efb8a12a88f8bd"

  url "https://github.com/maxchang3/QuietAX/releases/download/v#{version}/QuietAX-#{version}.zip"
  name "QuietAX"
  desc "Hide the System & App Protection Override icon in the menu bar"
  homepage "https://github.com/maxchang3/QuietAX"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "QuietAX.app"

  uninstall quit: "me.maxchang.quietax"

  zap trash: [
    "~/Library/LaunchAgents/me.maxchang.quietax.plist",
    "~/Library/Preferences/me.maxchang.quietax.plist",
  ]
end
