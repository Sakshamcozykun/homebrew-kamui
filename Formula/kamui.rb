class Kamui < Formula
  desc "Movies, anime, manga, music and books from your terminal"
  homepage "https://github.com/Sakshamcozykun/Kamui"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.9.0/kamui-darwin-arm64.tar.gz"
      sha256 "00299bcc76e89ef45f8c5c58ade3e993c9de8e990f9d5257c66c3dcc9399901e"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.9.0/kamui-darwin-amd64.tar.gz"
      sha256 "698aebf6c26fdef6940abb8f28bfa049346a9cc24cddbe7b477b828b50795349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.9.0/kamui-linux-arm64.tar.gz"
      sha256 "6b756d7bb991f7ed1c815743736224b6629742cfd96e981eee83a10b982fd109"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.9.0/kamui-linux-amd64.tar.gz"
      sha256 "2706262bd9561d5e67218291c9fae7aa442dba1885d196cbd80617b130770157"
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
