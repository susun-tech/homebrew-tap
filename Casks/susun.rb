cask "susun" do
  arch arm: "arm64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "66564e39c1f5a27c8609a1e8e1c4122e344af47efc1c4525d60e8cdb71398232",
         intel: "4c1196f28c18a72dc50557daa58d9b431242961aa1b7da03d98c369475fde526"

  url "https://github.com/susun-tech/susun/releases/download/v#{version}/susun-#{version}-#{arch}.dmg"
  name "Susun"
  desc "Database client for PostgreSQL, MySQL, SQL Server and SQLite"
  homepage "https://susun.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Susun.app"

  uninstall quit: "tech.susun.app"

  zap trash: [
    "~/Library/Application Support/susun",
    "~/Library/Caches/susun-updater",
    "~/Library/Caches/tech.susun.app",
    "~/Library/Caches/tech.susun.app.ShipIt",
    "~/Library/HTTPStorages/tech.susun.app",
    "~/Library/Preferences/tech.susun.app.plist",
    "~/Library/Saved Application State/tech.susun.app.savedState",
  ]
end
