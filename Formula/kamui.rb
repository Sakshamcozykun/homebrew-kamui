class Kamui < Formula
  desc "Movies, anime, manga, music and books from your terminal"
  homepage "https://github.com/Sakshamcozykun/Kamui"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.5.0/kamui-darwin-arm64.tar.gz"
      sha256 "13f7746a976218647dfd42624df42b72ea1b7beaae29311f462a8ab6a537af6f"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.5.0/kamui-darwin-amd64.tar.gz"
      sha256 "b0896a84be9b1f22026ff767087a598efe0e6584b2de987afd3a330dfbf280a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.5.0/kamui-linux-arm64.tar.gz"
      sha256 "392b3f59361ca700747cd21db27bb601684c0abbb4c94fe25159550e9f2f08ea"
    end

    on_intel do
      url "https://github.com/Sakshamcozykun/Kamui/releases/download/v0.5.0/kamui-linux-amd64.tar.gz"
      sha256 "d2a085ef782cfa43baa9212565b2e46de77cc5eaa968a4f1de803011236d849b"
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
