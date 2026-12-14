class Quantcode < Formula
  desc "AI coding assistant for Australian Government developers"
  homepage "https://code.quantcdn.io"
  version "1.4.3-quant.83"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/v1.4.3-quant.83/quantcode-darwin-arm64.zip"
      sha256 "d9f7b76be15a55a4543714ec63970840cc44ee85fa87f2aacdaeba9f45d95868"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/v1.4.3-quant.83/quantcode-darwin-x64.zip"
      sha256 "5b0baf6b6165302a65da782f451b007df8df29d4fefa3ea157f3c511fc341408"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/v1.4.3-quant.83/quantcode-linux-arm64.tar.gz"
      sha256 "de2691694231ba5286dee27e717205822b7a239ccf3717b5c93089bdbed6860b"
    end
    on_intel do
      url "https://github.com/quantcdn/quantcode-releases/releases/download/v1.4.3-quant.83/quantcode-linux-x64.tar.gz"
      sha256 "8ca1cb21980e72799f623757d9c470a46b8c5c796328e7f24a8b0dbad57aa6b6"
    end
  end

  def install
    bin.install "quantcode"
    bin.install_symlink bin/"quantcode" => "qcode"
  end

  test do
    assert_match "quantcode", shell_output("#{bin}/quantcode --version")
  end
end
