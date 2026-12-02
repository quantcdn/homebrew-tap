cask "quantcode-desktop-dev" do
  version "0.0.0-dev.20261202.gf35f907"

  on_arm do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261202.gf35f907/quantcode-desktop-dev-mac-arm64.dmg"
    sha256 "1bcd65219c89156111370972df2d7ddd028d5781333002c08f5d48a8029702bb"
  end

  on_intel do
    url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261202.gf35f907/quantcode-desktop-dev-mac-x64.dmg"
    sha256 "89d20cd11a8e2bfd393aae3f9364ece3b42aca0f10bba45629130e7ad3e21b2d"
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
