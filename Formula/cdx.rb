class Cdx < Formula
  desc "Google Drive and OneDrive as folders, from the terminal"
  homepage "https://cdx.meta-thinking.net/"
  version "0.1.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.0/cdx-0.1.0-mac-arm64.zip"
      sha256 "6312fb44c7cf2f925af173bb534942be9840cd5c2db5694809e13edc7623de10"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.0/cdx-0.1.0-mac-x64.zip"
      sha256 "f9e353b731987e373958e35996886d16d95f3b2e85c8d3b5bebd2a9cf09d10b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.0/cdx-0.1.0-linux-arm64.tar.gz"
      sha256 "2fa0475ed090b24c7129fb410ff7e084d574cedd7920b0a394debd0f0f12c838"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.0/cdx-0.1.0-linux-amd64.tar.gz"
      sha256 "c2babd3ba9106f890cc4d8ae802468ed0d7b06bfe42d313558f93a6ed9d27349"
    end
  end

  def install
    bin.install "cdx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cdx --version")
  end
end
