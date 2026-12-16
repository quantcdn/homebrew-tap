class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261216.gcf10e75"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261216.gcf10e75/quantcode-dev-darwin-arm64.zip"
      sha256 "49ba78e510b7a756337eae3918c3f121133a0cf93accc5b9db4e7bf61b098138"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261216.gcf10e75/quantcode-dev-darwin-x64.zip"
      sha256 "00f9e3910ff83b3f7835e396423556d7ad70ad5fe9c73c8524d87690e23e3ba6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261216.gcf10e75/quantcode-dev-linux-arm64.tar.gz"
      sha256 "fa465664967c3eedcc03a6fe5e296698fca955d835221482c4734fda9b1a30cc"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261216.gcf10e75/quantcode-dev-linux-x64.tar.gz"
      sha256 "57ee6041122b30f116d78ae2112f0d1ce90a6e26a80da6c8fd4892cb82d73a64"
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
