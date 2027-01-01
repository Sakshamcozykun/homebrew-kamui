class Kamui < Formula
  desc "Movies, anime, manga, music and books from your terminal"
  homepage "https://github.com/Sakshamcozykun/Kamui"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.7.0/kamui-darwin-arm64.tar.gz"
      sha256 "bafbcbbf4bdcd99bc1395db7b8954bacdbafdcd0606e34a4a40f4af863914c25"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.7.0/kamui-darwin-amd64.tar.gz"
      sha256 "c044b2459174eb8ddec2fad60c4e792dfb40393690d00c4b6f64c0ecde2df0e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.7.0/kamui-linux-arm64.tar.gz"
      sha256 "be70b0a07df0e20a5d53c61b019eba7c43f2588179c175165e0566737e7e30d1"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.7.0/kamui-linux-amd64.tar.gz"
      sha256 "964651c1f616d9a3754f5a72df1b8843b1839645e7c3d2d82ff2a27080ee0040"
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
