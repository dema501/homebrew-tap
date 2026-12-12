cask "strata" do
  version "0.2.29"
  sha256 "c6c431813c46fd46297c80569b9c6538e008d4812e9a4ce52391b45f95570f78"

  url "https://github.com/Niko1221/Strata/releases/download/v#{version}/Strata-#{version}-macos-arm64.dmg"
  name "Strata"
  desc "Local AI inference engine and desktop app"
  homepage "https://github.com/Niko1221/Strata"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Strata.app"

  zap trash: [
    "~/.local/share/strata",
    "~/.strata",
    "~/Library/Application Support/ai.strata.desktop",
    "~/Library/Caches/ai.strata.desktop",
    "~/Library/Preferences/ai.strata.desktop.plist",
    "~/Library/Saved Application State/ai.strata.desktop.savedState",
    "~/Library/WebKit/ai.strata.desktop",
  ]
end
