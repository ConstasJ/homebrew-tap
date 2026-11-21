class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.2/acanthis-v0.2.2-darwin-arm64.tar.gz"
      sha256 "439134d95b384f9aad1cf53425cf48a8ecef1886bbb7eeb3cdf12556bec35ead"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.2/acanthis-v0.2.2-darwin-x64.tar.gz"
      sha256 "c09fd539362099ab674ad48c106d98da5d0c32761137bc9c2b6c861f07f982fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.2/acanthis-v0.2.2-linux-arm64.tar.gz"
      sha256 "ec9b7dfdf9129da58fcded59b8e181037d34a3419fa9be6d736d042eec73c772"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.2.2/acanthis-v0.2.2-linux-x64.tar.gz"
      sha256 "4ecc27818380d824e40f0d4f4f293d703f2e1af478f1c70f832384dde7fe3a4e"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
