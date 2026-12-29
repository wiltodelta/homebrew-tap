cask "watch-me-sleep" do
  version "3.7.13"
  sha256 "2dfa14a6960a21bd7c59d547e3939825dfaed5a9a6702161ea55aebc71d1c900"

  url "https://github.com/wiltodelta/watch-me-sleep/releases/download/v#{version}/Watch-Me-Sleep-v#{version}-macOS.zip"
  name "Watch Me Sleep"
  desc "Sleep timer with automatic night watch and optional closed-eye detection"
  homepage "https://github.com/wiltodelta/watch-me-sleep"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Watch Me Sleep.app"

  uninstall quit: "com.wiltodelta.watchmesleep"

  zap trash: [
    "~/Library/Caches/com.wiltodelta.watchmesleep",
    "~/Library/HTTPStorages/com.wiltodelta.watchmesleep",
    "~/Library/HTTPStorages/com.wiltodelta.watchmesleep.binarycookies",
    "~/Library/Preferences/com.wiltodelta.watchmesleep.plist",
  ]
end
