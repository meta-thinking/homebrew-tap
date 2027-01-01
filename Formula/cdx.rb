class Cdx < Formula
  desc "Google Drive and OneDrive as folders, from the terminal"
  homepage "https://cdx.meta-thinking.net/"
  version "0.1.6"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.6/cdx-0.1.6-mac-arm64.zip"
      sha256 "e5d310ee9dfa0793c6b01d2d58dec291f7fd8a6bc86974adc609c67143f6c4fc"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.6/cdx-0.1.6-mac-x64.zip"
      sha256 "0f31335891efa2111525502acbfd7efd8c91462aa99c5f6eac7c370a9616c7fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.6/cdx-0.1.6-linux-arm64.tar.gz"
      sha256 "d271ad9c50c3a21e88daf16d2d75a560cbd219bab093149403f23e232a7ff421"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.6/cdx-0.1.6-linux-amd64.tar.gz"
      sha256 "998fc54d82d8e3f578e302be934473f322001e3c6c3b5e078a1934bc49f2ad9f"
    end
  end

  def install
    bin.install "cdx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cdx --version")
  end
end
