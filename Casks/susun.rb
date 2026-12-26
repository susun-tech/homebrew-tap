cask "susun" do
  arch arm: "arm64", intel: "x64"

  version "0.9.2"
  sha256 arm:   "bf534d5eef2ab03d53bbb12db13c0a9c99de6de6cd9a98b00ab837613afbbfb4",
         intel: "1b79092bef08c80b8a2a5426d44167c62981a42f1591c8632b89c591e7a65a1b"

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
