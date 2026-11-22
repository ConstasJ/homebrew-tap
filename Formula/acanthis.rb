class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.3/acanthis-v0.2.3-darwin-arm64.tar.gz"
      sha256 "0a671f3df45eeb1de711d2321fd28f033d823bed50dd8e546b8fbb65241d4906"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.3/acanthis-v0.2.3-darwin-x64.tar.gz"
      sha256 "cf2a0f7d75f191c2865455f6e6aa2edc230e98a4fc39b27684d1d22cea1e118a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.3/acanthis-v0.2.3-linux-arm64.tar.gz"
      sha256 "77fc3a1f25b9ba60e892e5e0226b282040762032f2ba8bde751fde60c4a88331"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.3/acanthis-v0.2.3-linux-x64.tar.gz"
      sha256 "252fbee35b4406c402c503b2696e3911882ef5bf8e7f070bdcbb22a116a840af"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
