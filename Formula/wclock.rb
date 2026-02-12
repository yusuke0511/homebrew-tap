class Wclock < Formula
  desc "Beautiful real-time world clock CLI displaying times across major cities"
  homepage "https://github.com/yusuke0511/world-clock-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-macos-amd64"
      sha256 "cacfbc19da2e60217d56c004e62072279e3eba4fe424a337b80b6095d66e146c"
    end
    on_arm do
      url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-macos-arm64"
      sha256 "5322c8b7117cc9f516bc1bf02d873e8f47deee7f07514ed0f8ff294c8a3fe471"
    end
  end

  on_linux do
    url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-linux-amd64"
    sha256 "3f3bac176a682fbaf2e460a36121874140e76b8d3fbfb2e7acc739bee1b75bad"
  end

  def install
    bin.install Dir["wclock-*"].first => "wclock"
  end

  test do
    system "#{bin}/wclock", "--help"
  end
end
