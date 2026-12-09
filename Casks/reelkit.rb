cask "reelkit" do
  arch arm: "-arm64", intel: ""

  version "0.0.1"
  sha256 arm:   "7bf1ea2a45c8e2092478e56cda7e3e974dc7b4e3f6ef52215b0a8582927ac691",
         intel: "6ba1ca091990e692f11729ddb4da8ac76c254273049c6796def1a7b0a5b6bdf8"

  url "https://updates.reelkit.so/stable/Reelkit-#{version}#{arch}.dmg"
  name "Reelkit"
  desc "Local studio, CLI, and MCP server for turning codebases into launch videos"
  homepage "https://reelkit.so/"

  livecheck do
    url "https://updates.reelkit.so/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Reelkit.app"
  binary "#{appdir}/Reelkit.app/Contents/Resources/bin/reelkit"

  zap trash: [
    "~/Library/Application Support/Reelkit",
    "~/Library/Caches/reelkit-updater",
    "~/Library/Caches/so.reelkit.studio",
    "~/Library/Caches/so.reelkit.studio.ShipIt",
    "~/Library/HTTPStorages/so.reelkit.studio",
    "~/Library/Logs/Reelkit",
    "~/Library/Preferences/so.reelkit.studio.plist",
    "~/Library/Saved Application State/so.reelkit.studio.savedState",
  ]
end
