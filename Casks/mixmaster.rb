cask "mixmaster" do
  version "0.7.10"
  sha256 "ace5b5291ab9bab14b5734b459351ef05984e5f5f1131cc371885381820be02b"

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
  depends_on :macos

  app "Mixmaster.app"

  # The app is not signed by Apple. Without this, macOS refuses to open it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mixmaster.app"]
  end

  zap trash: [
    "~/Library/Caches/local.mixmaster",
    "~/Library/WebKit/local.mixmaster",
  ]
end
