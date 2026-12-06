cask "ai-hub" do
  version "0.5.2"

  on_arm do
    sha256 "64cc8e7188f3651e9e9b5f3a107d25b068fca7ac6be2264e2cab83edb4541990"
    url "https://github.com/meta-thinking/homebrew-tap/releases/download/desktop-v#{version}/AI-Hub_#{version}_aarch64.app.tar.gz"
  end
  on_intel do
    sha256 "31defdc83fc4eb55400de42f8a17ba739cdeda3dc9a074b12cd01c7e6c54e84a"
    url "https://github.com/meta-thinking/homebrew-tap/releases/download/desktop-v#{version}/AI-Hub_#{version}_x64.app.tar.gz"
  end

  name "AI Hub"
  desc "Your AI subscriptions as one OpenAI-compatible endpoint"
  homepage "https://aihub.meta-thinking.net"

  app "AI Hub.app"

  zap trash: [
    "~/.ai-hub",
    "~/Library/Application Support/AI-Hub",
    "~/Library/Application Support/net.meta-thinking.ai-hub",
  ]

  caveats <<~EOS
    AI Hub is signed with a Developer ID and notarized by Apple, so it opens
    normally — no Gatekeeper prompt, nothing to disable.

    The `ai-hub` command line tool installs from the app itself:
    open AI Hub -> Server -> Install CLI.
  EOS
end
