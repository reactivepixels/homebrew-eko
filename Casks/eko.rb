cask "eko" do
  version "0.4.19"
  sha256 "fbcc6c68d24ee36d51200885844b4eeaf9db9e78c01affa7330c8a2ec381e7de"

  url "https://github.com/reactivepixels/eko/releases/download/v#{version}/EKO_#{version}_aarch64.dmg",
      verified: "github.com/reactivepixels/eko/"
  name "EKO"
  desc "Bit-perfect audiophile music player for macOS"
  homepage "https://eko.reactivepixels.com/"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "EKO.app"

  caveats <<~EOS
    EKO is not yet signed/notarized with an Apple Developer ID, so macOS may block it
    on first launch. If it does, remove the quarantine flag:
      xattr -dr com.apple.quarantine "/Applications/EKO.app"
  EOS

  zap trash: [
    "~/Library/Application Support/com.reactivepixels.eko",
    "~/Library/Caches/com.reactivepixels.eko",
    "~/Library/Preferences/com.reactivepixels.eko.plist",
    "~/Library/WebKit/com.reactivepixels.eko",
  ]
end
