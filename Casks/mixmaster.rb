cask "mixmaster" do
  version "0.7.9"
  sha256 "0ccd1b7df1d07725a41f3f8f2fee007fae8b0bb3199eb5ce491cbed7efca694d"

  url "https://github.com/trefvik/Mixmaster/releases/download/v#{version}/Mixmaster-#{version}-macos-universal.dmg"
  name "Mixmaster"
  desc "Mini-mastering of recorded DJ mixes"
  homepage "https://github.com/trefvik/Mixmaster"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself from its menu, so brew upgrade leaves it alone.
  auto_updates true

  app "Mixmaster.app"

  # The app is not signed by Apple. Without this, macOS refuses to open it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mixmaster.app"]
  end

  zap trash: [
    "~/Library/Caches/local.mixmaster",
    "~/Library/WebKit/local.mixmaster",
  ]
end
