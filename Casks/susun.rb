cask "susun" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "f8efa1c008611fd3ed7b8dc8a869586701758a2533b7dffc111bfc22caf70f2b",
         intel: "940b7c2d4ecb3ce3eff4ffb8ca752b783d1c6f050ff0d03ca3946e0874961ef3"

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
