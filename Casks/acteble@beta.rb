cask "acteble@beta" do
  conflicts_with cask: "acteble"
  version "0.0.0-beta.3507"
  sha256 "06e50bc12f33b512b73f269046eac3f032bd62982e08c7503f3b2e77642cab7f" # release-bumped

  url "https://github.com/acteble/homebrew-acteble/releases/download/v0.0.0-beta.3507/Acteble-0.0.0-beta.3507.dmg"
  name "Acteble Beta"
  desc "Desktop client for the Acteble platform (beta)"
  homepage "https://acteble.com/"

  auto_updates true
  depends_on macos: :big_sur

  app "Acteble.app", target: "Acteble Beta.app"

  zap trash: [
    "~/Library/Application Support/com.acteble.app",
    "~/Library/Caches/com.acteble.app",
    "~/Library/Preferences/com.acteble.app.plist",
    "~/Library/Saved Application State/com.acteble.app.savedState",
  ]
end
