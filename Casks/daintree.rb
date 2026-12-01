cask "daintree" do
  arch arm: "arm64", intel: "x64"

  version "0.53.0"
  sha256 arm:   "fcd03ac9b485b2fa61c4968db0822d3389b99e4cd6c8c2178e5fb8a6b3e73c05",
         intel: "984bb5f8aac95a4aac92e870233b3654916436961c1243d39bcc48c6dff617de"

  url "https://updates.daintree.org/releases/Daintree-#{version}-#{arch}.dmg"
  name "Daintree"
  desc "IDE for orchestrating AI coding agents across git worktrees"
  homepage "https://daintree.org/"

  livecheck do
    url "https://updates.daintree.org/releases/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Daintree.app"

  zap launchctl: "org.daintree.app.host",
      trash:     [
        "~/.daintree",
        "~/Library/Application Support/Daintree",
        "~/Library/Caches/daintree-updater",
        "~/Library/Caches/org.daintree.app",
        "~/Library/Caches/org.daintree.app.helper",
        "~/Library/Caches/org.daintree.app.ShipIt",
        "~/Library/HTTPStorages/org.daintree.app",
        "~/Library/HTTPStorages/org.daintree.app.helper",
        "~/Library/LaunchAgents/org.daintree.app.host.plist",
        "~/Library/LaunchAgents/org.daintree.app.schedules.*.plist",
        "~/Library/Logs/Daintree",
        "~/Library/Preferences/org.daintree.app.plist",
        "~/Library/Saved Application State/org.daintree.app.savedState",
        "~/Library/Services/Open in Daintree.workflow",
      ]
end
