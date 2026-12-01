cask "eko" do
  version "0.5.2"
  sha256 "ca95d181cf2c03450b6556ee510da9bf0ec52f5ee261fe0655cc786b13892c8d"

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
