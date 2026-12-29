cask "cloud-drive-x" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "e3f764d78f34832992157e80c809eb036541f4eff24e5330e35a8cb782985a2b",
         intel: "c1046e820e9ca89379d233af917879545ab4b4e2e88675ab119bfd74475d5d1e"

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
