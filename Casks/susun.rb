cask "susun" do
  arch arm: "arm64", intel: "x64"

  version "0.5.3"
  sha256 arm:   "714fd0da4d35755c0320bbd062ba78302fcd8ddd8f8cc54cde613e1d8bdc8214",
         intel: "0e8f265fecc640e52894854307bc3346341727800131ae57b6d8cdc739254611"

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
