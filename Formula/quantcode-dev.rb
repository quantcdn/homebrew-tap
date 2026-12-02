class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261202.gf35f907"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261202.gf35f907/quantcode-dev-darwin-arm64.zip"
      sha256 "dd04857a14c1c76ecaf775075811b807bf890029f14e6c3a2c0bd620d5e75431"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261202.gf35f907/quantcode-dev-darwin-x64.zip"
      sha256 "8fe8ab2e03818f5d39bbaf8959d38af569ccc519a32c396e9399cf87ed960656"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261202.gf35f907/quantcode-dev-linux-arm64.tar.gz"
      sha256 "eaccd5b926dbb9cd22407c818a8c476e8c666c0d317ef0952cf2c7c1f137108a"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261202.gf35f907/quantcode-dev-linux-x64.tar.gz"
      sha256 "ec253401f0e1a27ef960834685948b67cbe7cdff746723c9ccaa6c5b577fa48e"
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
