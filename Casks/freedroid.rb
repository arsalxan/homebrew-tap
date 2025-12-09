cask "freedroid" do
  version "1.0.0"
  sha256 "a42f838253db0b1a4fd6e35d77ec456f7631181d9f873439fa3196c2fd6bbb3e"

  url "https://github.com/arsalxan/FreeDroid/releases/download/v1.0.3/FreeDroid-#{version}-arm64-mac.zip"
  name "FreeDroid"
  desc "Transfer files between Mac and Android via USB"
  homepage "https://github.com/arsalxan/FreeDroid"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "FreeDroid.app"

  zap trash: [
    "~/Library/Application Support/FreeDroid",
    "~/Library/Preferences/com.freedroid.app.plist",
    "~/Library/Saved Application State/com.freedroid.app.savedState",
  ]
end
