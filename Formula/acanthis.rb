class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.1/acanthis-v0.2.1-darwin-arm64.tar.gz"
      sha256 "45248d6b9d5a201f75773f23d84a204c84beb84122be9350e95a99bd576abfc5"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.1/acanthis-v0.2.1-darwin-x64.tar.gz"
      sha256 "41e8e679a5e797a25f53efdf9bb2b2f13086c35a54c1159669406b1427429e4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.1/acanthis-v0.2.1-linux-arm64.tar.gz"
      sha256 "30a449c1a37730bb620806201dc1ef16fb0ea7fe585e9d85b5d958d026aaa00f"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.1/acanthis-v0.2.1-linux-x64.tar.gz"
      sha256 "67034a15a251497144198d3bc37594ed9100525d56ae3cc7d0f4f5e46a3aadf2"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
