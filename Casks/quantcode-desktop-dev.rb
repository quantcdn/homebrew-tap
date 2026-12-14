cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261214.ga62054d"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.ga62054d/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "097fce3822943a5a9d8fa80776f765bb3b4167483cdb117f4d0c633473004252"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.ga62054d/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "efa175ee25e4e3351adf11c79008713d9d791293ebd6e33e8043183e1393dcc4"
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
