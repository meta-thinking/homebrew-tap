class Cdx < Formula
  desc "Google Drive and OneDrive as folders, from the terminal"
  homepage "https://cdx.meta-thinking.net/"
  version "0.1.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.2/cdx-0.1.2-mac-arm64.zip"
      sha256 "fba719310fe29f18a2f246516da792d1ac5255c450904d95db366a63bfd72749"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.2/cdx-0.1.2-mac-x64.zip"
      sha256 "f0a6c04f6472961472cfdb6fa9d38adacfcfd3ae1a1a1baf2579894eecfeecea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.2/cdx-0.1.2-linux-arm64.tar.gz"
      sha256 "0dac67341ffbf0433d45f97959232f797e44b0c7db447c3c703cabec9b5da2af"
    end
    on_intel do
      url "https://github.com/heshamh96/cdx-cli/releases/download/v0.1.2/cdx-0.1.2-linux-amd64.tar.gz"
      sha256 "e6ca16bb340641139e9c6de9068a1f45701e3a9a3388d83ad571c0032c46907e"
    end
  end

  def install
    bin.install "cdx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cdx --version")
  end
end
