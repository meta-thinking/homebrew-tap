class Cdx < Formula
  desc "Google Drive and OneDrive as folders, from the terminal"
  homepage "https://cdx.meta-thinking.net/"
  version "0.1.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.1/cdx-0.1.1-mac-arm64.zip"
      sha256 "3d0f548539919e3727d45b8b16cd7f8280ad91e70abca3576d5a61b04476f41e"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.1/cdx-0.1.1-mac-x64.zip"
      sha256 "e96a0d3fbb586229dde30e3b3fb94dbcebb350e0ff43779b6ad3e68296d4d558"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.1/cdx-0.1.1-linux-arm64.tar.gz"
      sha256 "76511c3b612a5bb7de03e49661e6e91da9b84592bf4e254a43d6914acd6fd5ec"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.1/cdx-0.1.1-linux-amd64.tar.gz"
      sha256 "f34bece9e39322f3005d15d0bb40d1f8f78c44cc6f6cd90f9dd30bccd1f227e5"
    end
  end

  def install
    bin.install "cdx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cdx --version")
  end
end
