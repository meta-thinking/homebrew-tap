cask "cloud-drive-x" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "3c7bda85612a4f9bde5db7870c7eb1ac720b57a59f84b2b3d3f59aebb444f398",
         intel: "7e8faf9167b8d5ec7e4d71668ebb96e35ee4535d15a43bc02ee3851fc004e76b"

  url "https://github.com/heshamh96/Cloud-Drive-X/releases/download/v#{version}/Cloud-Drive-X-#{version}-mac-#{arch}.zip"
  name "Cloud-Drive-X"
  desc "Google Drive and OneDrive in Finder, with files that download on demand"
  homepage "https://cdx.meta-thinking.net/"

  depends_on macos: :ventura

  app "Cloud-Drive-X.app"

  uninstall quit: "net.meta-thinking.cloud-drive-x"
end
