cask "diskscout" do
  version "1.0.1"
  sha256 "d4203f0ebf7e4af44e8eb7cfae607ff6216fad5a0ddef966d886a53feb7e7848"

  url "https://github.com/vishwanath16/DiskScout/releases/download/v#{version}/DiskScout.dmg"
  name "DiskScout"
  desc "Storage manager that maps disk usage and cleans up duplicates and junk"
  homepage "https://vishwanath16.github.io/DiskScout/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DiskScout.app"

  # DiskScout is open source but not notarized by Apple. Clear the quarantine
  # flag so macOS doesn't block the first launch with a "Not Opened" warning.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DiskScout.app"]
  end

  uninstall quit: "com.diskscout.DiskScout"

  zap trash: [
    "~/Library/Application Support/DiskScout",
    "~/Library/Caches/com.diskscout.DiskScout",
    "~/Library/Preferences/com.diskscout.DiskScout.plist",
    "~/Library/Saved Application State/com.diskscout.DiskScout.savedState",
  ]

  caveats <<~EOS
    DiskScout needs Full Disk Access to see every folder and report accurate sizes.
    Turn it on in System Settings → Privacy & Security → Full Disk Access.
  EOS
end
