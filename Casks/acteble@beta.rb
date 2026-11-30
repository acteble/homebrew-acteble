cask "acteble@beta" do
  conflicts_with cask: "acteble"
  version "0.0.0-beta.3508"
  sha256 "78804f6795327e31f2626a54854427613c0ec285e8b2b7f6a0df53f9dc353f4c" # release-bumped

  url "https://github.com/acteble/homebrew-acteble/releases/download/v0.0.0-beta.3508/Acteble-0.0.0-beta.3508.dmg"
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
