class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.1/acanthis-v0.3.1-darwin-arm64.tar.gz"
      sha256 "f3452fcc1879af29b53d5d881ba1b037fa47d95435bf598b605eca184cb3b52c"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.1/acanthis-v0.3.1-darwin-x64.tar.gz"
      sha256 "8aead57392a082fe20ee3584bc4e29901942e7bfb5d5451d9332733a5d55e606"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.1/acanthis-v0.3.1-linux-arm64.tar.gz"
      sha256 "fc4e243fc5985ee2cd7e87611324a4d3cff821ac2f5f21ca3692bb03c89159aa"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.3.1/acanthis-v0.3.1-linux-x64.tar.gz"
      sha256 "5059bf1697e00ad200f4de7d983440b1c06558e8efc481113f2411ad6dea6ab8"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
