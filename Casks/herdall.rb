# Homebrew Cask for Herdall (published to edipert/homebrew-tap/Casks/herdall.rb).
cask "herdall" do
  version "0.2.0"
  sha256 "87b87ca5e330e7f5c347a77806a782d5db3a1501da038ac20466ab055c6f29af"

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
