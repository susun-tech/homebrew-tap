# Susun and Untai's Homebrew tap

To install either on a Mac (macOS 13 or later):

[Susun](https://susun.tech), a desktop database client for PostgreSQL, MySQL, SQL Server and SQLite:

```bash
brew install --cask susun-tech/tap/susun
```

[Untai](https://github.com/susun-tech/untai), a desktop board for beads (`bd`) issue databases, for Apple silicon only. It needs `bd` 1.4.0 or newer (`brew install beads`):

```bash
brew install --cask susun-tech/tap/untai
```

`brew upgrade` updates them. Susun can also update itself; Untai can't. To remove one:

```bash
brew uninstall --cask susun
```

Adding `--zap` also deletes what it saved on this Mac: Susun's connections, query history and settings, or Untai's list of recent projects and settings. Your beads stay in their projects.

Each app's code, releases and issues are in its own repository, [susun-tech/susun](https://github.com/susun-tech/susun) and [susun-tech/untai](https://github.com/susun-tech/untai). The casks here are moved to the latest releases by [a workflow](.github/workflows/update.yml) once a day.
