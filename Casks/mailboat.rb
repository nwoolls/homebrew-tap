cask "mailboat" do
  version "0.5.0"
  sha256 "69b6a3ef5c3805d1919c863fef2bb8b72d99eb35899aba9d47a851e28a4eed49"

  url "https://github.com/nwoolls/mailboat/releases/download/v#{version}/Mailboat_#{version}_universal.dmg",
      verified: "github.com/nwoolls/mailboat/"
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
