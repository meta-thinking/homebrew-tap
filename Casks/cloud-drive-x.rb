cask "cloud-drive-x" do
  arch arm: "arm64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "8eacce563f39facd187e3da78aa5532a95360e75dc0efb195075d5d92116effe",
         intel: "c6ccf338c3ed9256ae653dd0b2d3b954af79a86d1d58400789b62399fa734852"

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
