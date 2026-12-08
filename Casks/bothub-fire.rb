cask "bothub-fire" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "b8a9d986bb30ffe732b234f26027f2eb7c54fd8374f2848d16360f4ed923fada",
         intel: "76f3cc0610737075464e0efba60c3105e78f21c9ca48411bef3229522fca84ff"

  url "https://github.com/grx613/fire-trading-desktop/releases/download/v#{version}/BotHub-FiRe-#{version}-mac-#{arch}.dmg"
  name "BotHub FiRe"
  desc "FiRe Trading: charts, indicators, drawings and alerts"
  homepage "https://fire.bothub.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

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
