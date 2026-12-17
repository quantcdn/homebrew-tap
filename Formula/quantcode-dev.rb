class QuantcodeDev < Formula
  desc "AI coding assistant for Australian Government developers (dev channel)"
  homepage "https://code.quantcdn.io"
  version "0.0.0-dev.20261217.g29944d3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261217.g29944d3/quantcode-dev-darwin-arm64.zip"
      sha256 "83cf982246915d0741a7a2a41fee6dbd30db896c4b71b4d3bcb9248f814f68a7"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261217.g29944d3/quantcode-dev-darwin-x64.zip"
      sha256 "686cac922c293f295ecfeeb34b07697af32194956e4367cae917758447b11215"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261217.g29944d3/quantcode-dev-linux-arm64.tar.gz"
      sha256 "d1c89eb386710c2f557288da6ca8d8053c29ed94fe3fa80727571329507a79d2"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/dev-20261217.g29944d3/quantcode-dev-linux-x64.tar.gz"
      sha256 "a549017200e3975be6a200f132f9842dc1a295d442f65e4a10f00011092b385a"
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
