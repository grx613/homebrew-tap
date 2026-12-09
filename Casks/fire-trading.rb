cask "fire-trading" do
  arch arm: "arm64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "35013909b1625a689e21ecbf4d95c7123cb97a8870de6911d4c0c5a603b2a7d7",
         intel: "ed99ae98adc53f8fa99c4095441afee1f1e6f008fea79a1a093a374fef7feac7"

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
