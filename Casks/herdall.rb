# Homebrew Cask for Herdall (published to edipert/homebrew-tap/Casks/herdall.rb).
cask "herdall" do
  version "0.3.0"
  sha256 "dcc17d35ebd2c0336ceb50162f935ee5fac6b2f79d3f7148e2b7d11d8dc82677"

  url "https://github.com/edipert/herdall-releases/releases/download/v#{version}/Herdall-#{version}.dmg"
  name "Herdall"
  desc "Passive mission control & mobile companion for coding agents"
  homepage "https://herdall.dev"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Herdall.app"
  binary "#{appdir}/Herdall.app/Contents/Helpers/herdall"

  uninstall launchctl: "dev.herdall.daemon",
            quit:      "dev.herdall.mac"

  zap trash: [
    "~/.herdall",
    "~/Library/LaunchAgents/dev.herdall.daemon.plist",
    "~/Library/Preferences/dev.herdall.mac.plist",
  ]
end
