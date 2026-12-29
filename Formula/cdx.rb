class Cdx < Formula
  desc "Google Drive and OneDrive as folders, from the terminal"
  homepage "https://cdx.meta-thinking.net/"
  version "0.1.5"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.5/cdx-0.1.5-mac-arm64.zip"
      sha256 "861ece947931f966f42978d7aaee4ec40d7df048dff9f6f7046b73367c22afe1"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.5/cdx-0.1.5-mac-x64.zip"
      sha256 "49090b1ffed90b80dd95d1fd7cb38d4766c5acda86a70a75968898281ac22ac3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.5/cdx-0.1.5-linux-arm64.tar.gz"
      sha256 "41ba724cf8411093e4cd5ac40bf1baf0dd0706e7b5c6f2a841e31cffdbdcb076"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.5/cdx-0.1.5-linux-amd64.tar.gz"
      sha256 "5ec51f01d5b9b70d474ca42863a60c0323deb54d41c57ec1b27199581c8649e6"
    end
  end

  def install
    bin.install "cdx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cdx --version")
  end
end
