class Kamui < Formula
  desc "Movies, anime, manga, music and books from your terminal"
  homepage "https://github.com/Sakshamcozykun/Kamui"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.6.0/kamui-darwin-arm64.tar.gz"
      sha256 "06055a4d90a852baac145dba80e4e9c8ef53ace30277d79f7ede61666a0886e4"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.6.0/kamui-darwin-amd64.tar.gz"
      sha256 "41689e8733912fe05c76f9f546ed3eceb610aefee846b51c4c6bdbd5732e90f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.6.0/kamui-linux-arm64.tar.gz"
      sha256 "0b261de34c33819cf925eb9bae0fdcddcd26b722d6ebe7e813a6eb5bb14311a7"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.6.0/kamui-linux-amd64.tar.gz"
      sha256 "c386608a0c3925434d4a53aea47238c740c9fd72cf225aa46b9b828dfec40fbd"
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
