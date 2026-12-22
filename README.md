# Susun's Homebrew tap

[Susun](https://susun.tech) is a desktop database client for PostgreSQL, MySQL, SQL Server and SQLite. To install it on a Mac (macOS 13 or later):

```bash
brew install --cask susun-tech/tap/susun
```

Susun can update itself, and `brew upgrade` updates it too. To remove it:

```bash
brew uninstall --cask susun
```

Adding `--zap` also deletes your saved connections, query history and settings.

The app's code, releases and issues are in [susun-tech/susun](https://github.com/susun-tech/susun). The cask here is moved to the latest release by [a workflow](.github/workflows/update.yml) once a day.
