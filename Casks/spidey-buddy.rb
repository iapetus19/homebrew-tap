cask "spidey-buddy" do
  arch arm: "arm64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "e6a941f429e1e1df1a016f6724d5a7327770cc69d281d604d9ea4d96bcb4f842",
         intel: "01b2a387f50dd92170aa5ab9b205a3151814d372e158c636223ae5a04a074b4b"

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
