class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261215.gb0c9af5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261215.gb0c9af5/quantcode-dev-darwin-arm64.zip"
      sha256 "2413fb8d8c4d625c3c15d4b04e5764c46e138149f68cade0d5b3488931be3de4"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261215.gb0c9af5/quantcode-dev-darwin-x64.zip"
      sha256 "c17c26aaa8c8e853be5c38c013dc3b67495306306821a5597a4d30fb5a1dd886"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261215.gb0c9af5/quantcode-dev-linux-arm64.tar.gz"
      sha256 "00806e693a26b743f3704debb299f26878b96d52f10978ab2f4d16f0bfe36a5e"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261215.gb0c9af5/quantcode-dev-linux-x64.tar.gz"
      sha256 "cd639e3f5592a3cd798169fb9d11b29edd6311b301b89551b622d214887bf001"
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
