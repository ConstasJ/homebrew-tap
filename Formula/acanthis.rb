class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.0/acanthis-v0.3.0-darwin-arm64.tar.gz"
      sha256 "828f1c070be9332a9e929438cd2f51f1061d15a4067c6ffa3b989f657967424a"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.0/acanthis-v0.3.0-darwin-x64.tar.gz"
      sha256 "98634b81c1e47949067fc1d8ae0ea13cebff89914c57eb2cc7c7a19ca2e2584a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.0/acanthis-v0.3.0-linux-arm64.tar.gz"
      sha256 "5196591cb56c7cb21c3a03682d16a47d276ffd280b2999a317e40a1b323b1b46"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.0/acanthis-v0.3.0-linux-x64.tar.gz"
      sha256 "02fe983d1068de6378fb8ee4075b8f9d3b1ff9618f37f23732670059cbfc343b"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
