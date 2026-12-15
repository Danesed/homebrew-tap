# The cask for the Danesed/homebrew-tap repository. Scripts/cask.sh fills in the
# version and checksum of a release and writes the result into a tap checkout.
cask "mustats" do
  version "0.2.7"
  sha256 "aca1eab1c4a4c0b24f921972523ea0c0e3a666c8dd628d3b22f43f8279fa3f8f"

  url "https://github.com/Danesed/muStats/releases/download/v#{version}/muStats.dmg"
  name "μStats"
  desc "Lightweight system monitor for the menu bar"
  homepage "https://github.com/Danesed/muStats"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "muStats.app"
  binary "#{appdir}/muStats.app/Contents/MacOS/muStats", target: "mustats"

  # Signed ad hoc, not notarized: without this Gatekeeper blocks the first launch.
  # Drop it once releases carry a Developer ID signature.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/muStats.app"]
  end

  uninstall quit: "com.danesed.muStats"

  zap trash: [
    "~/Library/Application Support/muStats",
    "~/Library/Caches/com.danesed.muStats",
    "~/Library/Containers/com.danesed.muStats.widgets",
    "~/Library/HTTPStorages/com.danesed.muStats",
    "~/Library/HTTPStorages/com.danesed.muStats.binarycookies",
    "~/Library/Preferences/com.danesed.muStats.plist",
  ]
end
