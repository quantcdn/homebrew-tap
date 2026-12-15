cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261215.gb0c9af5"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261215.gb0c9af5/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "0be17ef4d00b65823595fcc5ebc647b59771271b6affe2cf4ba514e78493ca35"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261215.gb0c9af5/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "ef1c5eba1101b741b35e3fdc2d60d2b05e798bd365e02e6ad42b5ecd7119bde6"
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
