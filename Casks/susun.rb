cask "susun" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "76e535c4848945e80f12fd02957a502d2e9b56795b0beda9a25fee47de0dfea4",
         intel: "21068f1f16de91a0b191f60218258f3e4226aad1231de9e1b44546da33c54547"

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
