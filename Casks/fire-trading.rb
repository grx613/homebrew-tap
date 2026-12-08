cask "fire-trading" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "d81c6acbbe8b4309f91c67111c2754ef32f8f4b7e4176465f8fc8b8fbae807d6",
         intel: "381a1f0ff8fd0ed841eb455f6aba72b6e0a2ae9accbf3ae52e29dcc0cbe4672f"

  url "https://github.com/grx613/fire-trading-desktop/releases/download/v#{version}/FiRe-Trading-#{version}-mac-#{arch}.dmg"
  name "FiRe Trading"
  desc "FiRe Trading: charts, indicators, drawings and alerts"
  homepage "https://fire.bothub.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "FiRe Trading.app"

  zap trash: [
    "~/Library/Application Support/BotHub FiRe",
    "~/Library/Logs/BotHub FiRe",
    "~/Library/Logs/FiRe Trading",
    "~/Library/Preferences/chat.bothub.fire.plist",
    "~/Library/Saved Application State/chat.bothub.fire.savedState",
  ]

  caveats <<~EOS
    FiRe Trading is not yet signed with an Apple Developer ID.
    On first launch, right-click the app in Applications and choose "Open",
    or allow it in System Settings → Privacy & Security → "Open Anyway".
    The app updates itself (Help → Check for updates).
  EOS
end
