cask "spidey-buddy" do
  arch arm: "arm64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "17e0b03297df2574091ca742602ba2200ad606e3c6b480452675310b177ddc81",
         intel: "652b614a191c9b0557baa659f52aaabd36d2e4f39f76df06ecd1193cb70290cc"

  url "https://github.com/iapetus19/spidey-buddy/releases/download/v#{version}/Spidey-Buddy-#{version}-#{arch}.dmg"
  name "Spidey Buddy"
  desc "Lightweight macOS desktop companion with 20 suits, drop shelf, and Pomodoro timer"
  homepage "https://github.com/iapetus19/spidey-buddy"

  app "Spidey Buddy.app"

  caveats <<~EOS
    Spidey Buddy is currently unsigned. If macOS Gatekeeper blocks the first launch, run:
      xattr -cr "/Applications/Spidey Buddy.app"
  EOS

  zap trash: [
    "~/Library/Application Support/desktop-buddy",
    "~/Library/Application Support/Spidey Buddy",
    "~/Library/Preferences/com.iapetus19.spidey-buddy.plist",
    "~/Library/Saved Application State/com.iapetus19.spidey-buddy.savedState",
  ]
end
