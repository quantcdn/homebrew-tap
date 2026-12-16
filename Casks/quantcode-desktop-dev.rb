cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261216.gcf10e75"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261216.gcf10e75/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "e4025aba9dbeb0b6432d43f84fdfd86edae899396b67eafe0766ba81b698d89e"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261216.gcf10e75/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "c5ff7a4795fe22f7320eef49357e0842f16dc933e92722ad541569529a632672"
  end

  name "QuantCode Dev"
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"

  app "QuantCode Dev.app"

  zap trash: [
    "~/Library/Application Support/cloud.quantcdn.code.dev",
    "~/Library/Preferences/cloud.quantcdn.code.dev.plist",
  ]
end
