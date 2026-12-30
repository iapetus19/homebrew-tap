cask "spidey-buddy" do
  arch arm: "arm64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "835ae731ab04ca69709874bf3611c258814d3ee280c103ebd1443c0a8c7a3430",
         intel: "06c61c3eb5fbf13e8befcd3b3791acdf10f097f07d44914b98e988364c80bead"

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
