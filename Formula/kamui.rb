class Kamui < Formula
  desc "Movies, anime, manga, music and books from your terminal"
  homepage "https://github.com/Sakshamcozykun/Kamui"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.8.0/kamui-darwin-arm64.tar.gz"
      sha256 "9e739b3134096cfdcc6df756c37e4acfc5bf06071ccab176a1b522ee595ab428"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.8.0/kamui-darwin-amd64.tar.gz"
      sha256 "670ef21eb61dea4f5cdcb24cd740c22e56784d40c73a9e7cb18a27ca2c81c1da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.8.0/kamui-linux-arm64.tar.gz"
      sha256 "331448691c048399c40046734c807e87d50e1e0a4f80eb7a08ad84e2c9c9b4e2"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.8.0/kamui-linux-amd64.tar.gz"
      sha256 "d720d75f61d324f108db6b211fef1861e7da8fd08c70a337c39f756f169e6326"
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
