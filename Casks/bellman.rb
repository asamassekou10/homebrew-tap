# Homebrew cask for Bellman. Lives in our own tap first (homebrew-cask needs a notable app):
#   brew install --cask <github-owner>/tap/bellman
# Filled in by scripts/cask.sh after each release.
cask "bellman" do
  version "0.1.0"
  sha256 "e2b47335ab5f461a802d4c8f15fb8515ccb918765223f5d78f2190a99973bf80"

  url "https://getbellman.com/downloads/Bellman-#{version}.dmg"
  name "Bellman"
  desc "Menu bar hub for coding agents: approvals, risk guard, review inbox"
  homepage "https://getbellman.com/"

  livecheck do
    url "https://getbellman.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Bellman.app"

  uninstall quit: "app.bellman.mac"

  zap trash: [
    "~/Library/Application Support/Bellman",
    "~/Library/Preferences/app.bellman.mac.plist",
  ]

  caveats <<~EOS
    Bellman adds hooks to your agents' settings when you connect them in the app.
    Disconnect them in Bellman (Settings → General) before uninstalling.
  EOS
end
