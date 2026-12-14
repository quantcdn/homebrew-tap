cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261214.g5cb5a58"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.g5cb5a58/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "d0bf190e41016b0ca5e4a183dc7328c826c737f2aeec0c025a757619acdf160d"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.g5cb5a58/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "d5798721fb03252f5087591d20ab1c63f4277d5df7e2b1d195eb182444df12ff"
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
