class Acanthis < Formula
  desc "Dual-mode EPUB 3.0 export CLI for Acanthis"
  homepage "https://github.com/ConstasJ/Acanthis"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.0/acanthis-v0.4.0-darwin-arm64.tar.gz"
      sha256 "e23e7bde8a378c7ee44efd908e2a1f46b63045d6bd954c9d94b66bf68bd0efd6"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.0/acanthis-v0.4.0-darwin-x64.tar.gz"
      sha256 "e81a116aff4cbfb6e23d22014da7af1517d301a983fea2d5214f1a8837ca652d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.0/acanthis-v0.4.0-linux-arm64.tar.gz"
      sha256 "5cb79eaeff7cd17428888d39bcd6c35d8dfbdb4dcc85bd5a6e51d3f546b49217"
    elsif Hardware::CPU.intel?
      url "https://github.com/ConstasJ/Acanthis/releases/download/%40acanthis-dec%2Fcli%400.4.0/acanthis-v0.4.0-linux-x64.tar.gz"
      sha256 "68eb0edab04f0172548135446a5ed4c80adcbf7b4f83b9cbbd74fc345625c588"
    end
  end

  def install
    bin.install "acanthis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acanthis --version")
  end
end
