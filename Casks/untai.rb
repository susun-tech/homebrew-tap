cask "untai" do
  version "0.2.1"
  sha256 "38abf3817ccea11beff474d6e3b9b35ee91f1f2ac9dfa4fcd0d432ce069b3e5f"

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
