class Pb < Formula
  desc "CLI em Rust para as APIs do PagBank"
  homepage "https://github.com/vinycalves/pagbank-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vinycalves/pagbank-cli/releases/download/v0.3.0/pb-aarch64-apple-darwin.tar.gz"
      sha256 "17b6d84a6b5738315c0e61f2dc53b3bcb4967b1f339c4b57c0cea1ba7bb8b10c"
    end
    on_intel do
      url "https://github.com/vinycalves/pagbank-cli/releases/download/v0.3.0/pb-x86_64-apple-darwin.tar.gz"
      sha256 "418d80d13b7939c2567fd6ca26742b5584f5ca59c707e64b15c715b622630e33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vinycalves/pagbank-cli/releases/download/v0.3.0/pb-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71f8b721d1f829653d9b7c04eba3997c83f58f8ee9d2776c031692e346a255e5"
    end
    on_intel do
      url "https://github.com/vinycalves/pagbank-cli/releases/download/v0.3.0/pb-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba50931d1a493374a278980d3bbdfeafd7b10afdf12cb79f0024e4a7d12450b8"
    end
  end

  def install
    bin.install "pb"
  end

  test do
    assert_match "pb #{version}", shell_output("#{bin}/pb --version")
  end
end
