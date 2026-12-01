cask "eko" do
  version "0.5.1"
  sha256 "09ea0d13ef40d96df1a9142919aa734e29c199753d8c24e92882fde4fc374d60"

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
