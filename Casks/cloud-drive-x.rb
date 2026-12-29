cask "cloud-drive-x" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "0f1a192999e74626846d741e77934fa4693973c44e2a473a3710b93a58b23d3f",
         intel: "8e9258e34a2883ae69cdbc18422b3b919e03ac0e74d5db0474f6f3e87e31914d"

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
