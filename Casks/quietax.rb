cask "quietax" do
  version "0.1.0"
  sha256 "d10f07726cb06308cd1b8f3cd75c5efb2ae01bfa85cf10eac42122ae2ee89850"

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
