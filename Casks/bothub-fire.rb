cask "bothub-fire" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "6ecb5cea7e9b6d8f40379d0aabc07a10389bbd378ec98b60c6bc8ed6f1dc088a",
         intel: "edcb740cf50aa7fd8006f208bb8ed4f7eb80396be0a57306b371011e98aa4d9b"

  url "https://github.com/grx613/fire-trading-desktop/releases/download/v#{version}/BotHub-FiRe-#{version}-mac-#{arch}.dmg",
      verified: "github.com/grx613/fire-trading-desktop/"
  name "BotHub FiRe"
  desc "FiRe Trading: charts, indicators, drawings and alerts"
  homepage "https://fire.bothub.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "BotHub FiRe.app"

  zap trash: [
    "~/Library/Application Support/BotHub FiRe",
    "~/Library/Logs/BotHub FiRe",
    "~/Library/Preferences/chat.bothub.fire.plist",
    "~/Library/Saved Application State/chat.bothub.fire.savedState",
  ]

  caveats <<~EOS
    BotHub FiRe is not yet signed with an Apple Developer ID.
    On first launch, right-click the app in Applications and choose "Open",
    or allow it in System Settings → Privacy & Security → "Open Anyway".
    The app updates itself (Help → Check for updates).
  EOS
end
