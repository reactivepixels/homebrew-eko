cask "eko" do
  version "0.4.38"
  sha256 "a2eceb1bf993433cc3c876195b185724c4bfd31b896129f2aadf461aee244cf1"

  url "https://github.com/reactivepixels/eko/releases/download/v#{version}/EKO_#{version}_universal.dmg",
      verified: "github.com/reactivepixels/eko/"
  name "EKO"
  desc "Player for Navidrome and self-hosted music libraries"
  homepage "https://reactivepixels.com/eko"

  # Signed & notarized universal build (Apple Silicon + Intel); the app updates itself.
  auto_updates true
  depends_on macos: :big_sur

  app "EKO.app"

  zap trash: [
    "~/Library/Application Support/com.reactivepixels.eko",
    "~/Library/Caches/com.reactivepixels.eko",
    "~/Library/Preferences/com.reactivepixels.eko.plist",
    "~/Library/WebKit/com.reactivepixels.eko",
  ]
end
