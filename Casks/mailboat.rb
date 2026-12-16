cask "mailboat" do
  version "0.6.0"
  sha256 "4caf4c9c197e6ecd0b3faf969487cda6055291b9cf87446dc8d2b1c124cdfab2"

  url "https://github.com/nwoolls/mailboat/releases/download/v#{version}/Mailboat_#{version}_universal.dmg"
  name "Mailboat"
  desc "Desktop client for Gmail"
  homepage "https://getmailboat.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mailboat.app"

  uninstall quit: "com.nwoolls.mailboat"

  zap trash: [
    "~/Library/Application Support/com.nwoolls.mailboat",
    "~/Library/Caches/com.nwoolls.mailboat",
    "~/Library/HTTPStorages/com.nwoolls.mailboat",
    "~/Library/Logs/com.nwoolls.mailboat",
    "~/Library/Preferences/com.nwoolls.mailboat.plist",
    "~/Library/Saved Application State/com.nwoolls.mailboat.savedState",
    "~/Library/WebKit/com.nwoolls.mailboat",
  ]

  caveats <<~EOS
    #{token} updates itself. Its Google sign-ins and the key that encrypts its
    cache are kept in the login keychain, which `brew uninstall --zap` leaves
    in place.
  EOS
end
