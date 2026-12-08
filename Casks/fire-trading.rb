cask "fire-trading" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "b23b809411a1bd583fa85c12f82d30dbe240477eb6a85bcedc8f69625e26f10c",
         intel: "10292ead6d6ae9f5eb0805fe85872e466a0b841a2b176118cd4863834302c6df"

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
