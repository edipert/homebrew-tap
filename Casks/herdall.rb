# Homebrew Cask for Herdall (published to edipert/homebrew-tap/Casks/herdall.rb).
cask "herdall" do
  version "0.1.0"
  sha256 "84580ae47de46619b4b52191c29d5fdc8cc5469815ccf49e2b18ba8f10ce77c9"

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
