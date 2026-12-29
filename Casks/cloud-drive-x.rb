cask "cloud-drive-x" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "57a3b3cb5073aab547c2029691966ebddc5f0168fee6de27ed319820599c08af",
         intel: "3d3d66beaca6cd91783af281cf03886261eb924c591ef1e040627d37840f1e99"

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
