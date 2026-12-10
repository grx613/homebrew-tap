cask "fire-trading" do
  arch arm: "arm64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "dc9355699c8740a9b7e3a259606df6aaa08d3b39fba8581055f19d5b365bc329",
         intel: "381d648cda41ca5cc5a80cd46a45ddb776699acbb6fbf889181fda09bb968ac8"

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
