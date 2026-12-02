cask "eko" do
  version "0.5.3"
  sha256 "a238ba159d2922e7a66c82d85cf6d604be039a40de933e76b8fd57782a0aace3"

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
