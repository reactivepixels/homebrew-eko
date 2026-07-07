cask "eko" do
  version "0.4.25"
  sha256 "786990c66a32baa9da44e088a21cd20fc5811ca257a48c156778b31994236f12"

  url "https://github.com/reactivepixels/eko/releases/download/v#{version}/EKO_#{version}_universal.dmg",
      verified: "github.com/reactivepixels/eko/"
  name "EKO"
  desc "Bit-perfect audiophile music player for macOS"
  homepage "https://eko.reactivepixels.com/"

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
