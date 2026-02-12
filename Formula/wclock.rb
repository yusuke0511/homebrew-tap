class Wclock < Formula
  desc "Beautiful real-time world clock CLI displaying times across major cities"
  homepage "https://github.com/yusuke0511/world-clock-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-macos-amd64"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
    on_arm do
      url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-macos-arm64"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
  end

  on_linux do
    url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-linux-amd64"
    sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  end

  def install
    bin.install Dir["wclock-*"].first => "wclock"
  end

  test do
    system "#{bin}/wclock", "--help"
  end
end
