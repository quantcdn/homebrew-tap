class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261214.ga62054d"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.ga62054d/quantcode-dev-darwin-arm64.zip"
      sha256 "e23593fac8d34c001e1ccebf4590a905b29d14f489b513209f359115a50d607b"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.ga62054d/quantcode-dev-darwin-x64.zip"
      sha256 "4504f1c2631c91077ad1ef4c13255a7e5d87e80268ab69692469f1638700a7c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.ga62054d/quantcode-dev-linux-arm64.tar.gz"
      sha256 "4a22dd93ab213984af502f5e532f6feb2a5b659f78335deb1e40e556df26c578"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.ga62054d/quantcode-dev-linux-x64.tar.gz"
      sha256 "4c372e4a92286c38cf5a64bc5382f68ff9510661e2a10289460172977353c65c"
    end
  end

  def install
    bin.install "quantcode-dev"
    bin.install_symlink bin/"quantcode-dev" => "qcode-dev"
  end

  test do
    assert_match "quantcode", shell_output("#{bin}/quantcode-dev --version")
  end
end
