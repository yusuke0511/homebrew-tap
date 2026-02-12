class Wclock < Formula
  desc "Beautiful real-time world clock CLI displaying times across major cities"
  homepage "https://github.com/yusuke0511/world-clock-cli"
  version "0.1.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-macos-amd64"
    sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-macos-arm64"
    sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  elsif OS.linux?
    url "https://github.com/yusuke0511/world-clock-cli/releases/download/v0.1.0/wclock-linux-amd64"
    sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  end

  def install
    bin.install "wclock-macos-amd64" => "wclock" if OS.mac? && Hardware::CPU.intel?
    bin.install "wclock-macos-arm64" => "wclock" if OS.mac? && Hardware::CPU.arm?
    bin.install "wclock-linux-amd64" => "wclock" if OS.linux?
  end

  test do
    assert_match "wclock", shell_output("#{bin}/wclock --help", 1)
  end
end
