cask "untai" do
  version "0.13.0"
  sha256 "b28e81f5c3706d3dfe7f8b67bedfacf20b508b6f2c52fdc7d6090c2246b72455"

  url "https://github.com/susun-tech/untai/releases/download/v#{version}/untai-#{version}-arm64.dmg"
  name "Untai"
  desc "Board for beads (bd) issue databases"
  homepage "https://github.com/susun-tech/untai"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Untai.app"

  uninstall quit: "tech.susun.untai"

  zap trash: [
    "~/Library/Application Support/Untai",
    "~/Library/Caches/tech.susun.untai",
    "~/Library/Caches/tech.susun.untai.ShipIt",
    "~/Library/Caches/untai-updater",
    "~/Library/HTTPStorages/tech.susun.untai",
    "~/Library/Preferences/tech.susun.untai.plist",
    "~/Library/Saved Application State/tech.susun.untai.savedState",
  ]

  caveats <<~EOS
    Untai runs your own bd, 1.4.0 or newer. If you don't have it:
      brew install beads
  EOS
end
