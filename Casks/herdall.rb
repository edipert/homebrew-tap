# Homebrew Cask for Herdall (published to edipert/homebrew-tap/Casks/herdall.rb).
cask "herdall" do
  version "0.5.0"
  sha256 "4101d7f47b07538b6fdb2832c33cd71e9bd601acae4b83d099051428789f72ad"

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
