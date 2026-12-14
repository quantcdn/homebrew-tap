cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261214.gcbf7bcf"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.gcbf7bcf/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "3ab98cc7a1b033b95c8a19e2beb78537a68e6770e281252ec661ec3a163de210"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.gcbf7bcf/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "552c667e4756537b54579b38dfd90cf0ef5e7906afb89edfbd6bfe18bb76994e"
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
