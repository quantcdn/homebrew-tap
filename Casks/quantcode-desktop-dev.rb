cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261217.g29944d3"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261217.g29944d3/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "3daaf2b04ec869c800651f40fcd20ca4d34d522b128c71a8f993f01b57cbbdc6"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261217.g29944d3/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "219eb6982874b8d096fc50dbaf1cce8438f6e0a0214d886f658c0d1d2fe5862a"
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
