cask "cloud-drive-x" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "ccb1cb8cb2b92034b0926445c2b2321e50ebd26786791a41c3b243659d3369c8",
         intel: "45cc3a2dcd23364ae59bcc8d168c1a0ca9fd727b3eeaaa99cb7522b4159357ba"

  url "https://github.com/heshamh96/Cloud-Drive-X/releases/download/v#{version}/Cloud-Drive-X-#{version}-mac-#{arch}.zip"
  name "Cloud-Drive-X"
  desc "Google Drive and OneDrive in Finder, with files that download on demand"
  homepage "https://cdx.meta-thinking.net/"

  depends_on macos: :ventura

  app "Cloud-Drive-X.app"

  uninstall quit: "net.meta-thinking.cloud-drive-x"

  zap trash: [
    "~/.cache/cdx",
    "~/.config/cdx",
    "~/Library/Caches/net.meta-thinking.cloud-drive-x",
    "~/Library/Preferences/net.meta-thinking.cloud-drive-x.plist",
    "~/Library/WebKit/net.meta-thinking.cloud-drive-x",
  ]
end
