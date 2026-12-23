cask "sidekick-mouse" do
  version "1.0.0"
  sha256 "98ae396c7e522a6d0b6913b69518cbf264e1c8b1c12a09fa5ed151ca3afaf45e"

  url "https://github.com/vishwanath16/SideKick/releases/download/v#{version}/SideKick-#{version}.zip"
  name "SideKick"
  desc "Program mouse side and middle buttons and get smooth scrolling"
  homepage "https://vishwanath16.github.io/SideKick/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SideKick.app"

  # SideKick is open source but not notarized by Apple. Clear the quarantine
  # flag so macOS doesn't block the first launch with a "Not Opened" warning.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/SideKick.app"]
  end

  uninstall quit: "app.sidekick.mouse"

  zap trash: "~/Library/Application Support/SideKick"

  caveats <<~EOS
    SideKick needs Accessibility access to read mouse buttons and send shortcuts.
    Turn it on in System Settings → Privacy & Security → Accessibility.
  EOS
end
