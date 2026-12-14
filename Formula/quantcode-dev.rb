class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261214.gcbf7bcf"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.gcbf7bcf/quantcode-dev-darwin-arm64.zip"
      sha256 "7d6f66180df8d454cb0df2c8d98cfa5097b51b59968da9d365d9c3541dd0288f"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.gcbf7bcf/quantcode-dev-darwin-x64.zip"
      sha256 "d1c3771d335d25c69c030faa03730859a3ed1b772c82587b5ee100a6ad786b8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.gcbf7bcf/quantcode-dev-linux-arm64.tar.gz"
      sha256 "5494ac5d18cf4c69826f1004d9c41745164fae1acaf79b4e235a2c5972e1cc5d"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.gcbf7bcf/quantcode-dev-linux-x64.tar.gz"
      sha256 "e543144918bcec91de2292c19d98a63f5699a2a6b5668fd8d2b8be3c6d071b18"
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
