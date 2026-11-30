class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.1/acanthis-v0.4.1-darwin-arm64.tar.gz"
      sha256 "6007f8b18ed9becb622bc0c68b0589a55c775c53eb3238a51be21bb477d4e9b1"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.1/acanthis-v0.4.1-darwin-x64.tar.gz"
      sha256 "f8580efcd028dea181f221ce45580861a79cadc2af0506f718b9f39164e7d76a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.1/acanthis-v0.4.1-linux-arm64.tar.gz"
      sha256 "711f4419a2e822ae3f2d5facc29b76b7d4aed54cecba3ad6c449c4bd8726839f"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.1/acanthis-v0.4.1-linux-x64.tar.gz"
      sha256 "e14dee27d64addb511b65c7875e240a993575c2d034a5eacf26b71a6adde647a"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
