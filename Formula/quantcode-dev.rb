class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261214.g5cb5a58"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.g5cb5a58/quantcode-dev-darwin-arm64.zip"
      sha256 "f03d85440da38df2236d4129ff51b46ecca21f68447932d43ccd8564b956d812"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.g5cb5a58/quantcode-dev-darwin-x64.zip"
      sha256 "c1a52e811bc3ce0af3565836cb79891fd5fbc0da9d13cce9c91e6e3ad3dc3ebe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.g5cb5a58/quantcode-dev-linux-arm64.tar.gz"
      sha256 "e37ee6413f72002e703bcbb011d78ff16a75fcaa34038f0e370b6213ab7abfcd"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261214.g5cb5a58/quantcode-dev-linux-x64.tar.gz"
      sha256 "f1ede251acea0a3ddbaea9b91eb467bd0323f8c55a2760ecfd410c466ad1d5b1"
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
