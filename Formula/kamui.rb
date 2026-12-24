class Kamui < Formula
  desc "Movies, anime, manga, music and books from your terminal"
  homepage "https://github.com/Sakshamcozykun/Kamui"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.4.0/kamui-darwin-arm64.tar.gz"
      sha256 "2d41a5c03da0cf226df352693446e1016dd6bdfc6cc3f12940b4cbd5b7c70e7f"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.4.0/kamui-darwin-amd64.tar.gz"
      sha256 "720e15cb6966e672f75b201f9fd0e3bfd6d6614b0a11b922f62836b967735db4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.4.0/kamui-linux-arm64.tar.gz"
      sha256 "14870e92333f7f48644cff807bbcc3809fbbeb6ed3c94e53d1c71cffa9681f1a"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.4.0/kamui-linux-amd64.tar.gz"
      sha256 "0d71b0a5fb9c7a26c35831c0fd6eea91daf8294dc9c30335daa9b00aa11e8c2d"
    end
  end

  def install
    bin.install "kamui"
  end

  test do
    ENV["KAMUI_NO_UPDATE"] = "1"
    assert_match "kamui", shell_output("#{bin}/kamui --help").downcase
  end
end
