class Cdx < Formula
  desc "Google Drive and OneDrive as folders, from the terminal"
  homepage "https://cdx.meta-thinking.net/"
  version "0.1.4"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.4/cdx-0.1.4-mac-arm64.zip"
      sha256 "3e0b990daf3576e42a925ffd537d298a1636aa0b5dfb002d763b6487fae0fe76"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.4/cdx-0.1.4-mac-x64.zip"
      sha256 "90fa4a81fe5acfc9ce1943fcde77423051732e770dd4cc055f274d4b8670ef01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.4/cdx-0.1.4-linux-arm64.tar.gz"
      sha256 "5fd0e7841395716a5d7b4851485780bded8c5db5566899af836893fe2f39b449"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.4/cdx-0.1.4-linux-amd64.tar.gz"
      sha256 "fac56af9acaab7baa6ffa3209c0add8afa434831211bf238ca32d660fae3ae64"
    end
  end

  def install
    bin.install "cdx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cdx --version")
  end
end
