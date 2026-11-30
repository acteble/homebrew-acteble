cask "acteble@beta" do
  conflicts_with cask: "acteble"
  version "0.0.0-beta.3503"
  sha256 "eea5b600e2d5a8a7d3dd337c05937672c486c6f1e4f5f824930d1155dfe59268" # release-bumped

  url "https://github.com/acteble/homebrew-acteble/releases/download/v0.0.0-beta.3503/Acteble-0.0.0-beta.3503.dmg"
  name "Acteble"
  desc "Desktop client for the Acteble platform (beta)"
  homepage "https://acteble.com/"

  auto_updates true
  depends_on macos: :big_sur

  app "Acteble.app"

  zap trash: [
    "~/Library/Application Support/com.acteble.app",
    "~/Library/Caches/com.acteble.app",
    "~/Library/Preferences/com.acteble.app.plist",
    "~/Library/Saved Application State/com.acteble.app.savedState",
  ]
end
