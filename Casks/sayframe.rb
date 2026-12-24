cask "sayframe" do
  version "1.2.10"
  sha256 "636b849e1e0ddcea910a9e9a664873e21409f1c29c5d226944998f9e5852c98a"

  url "https://dl.sayframe.app/Sayframe-#{version}.dmg"
  name "Sayframe"
  desc "Private on-device voice-to-text transcription"
  homepage "https://sayframe.app/"

  livecheck do
    url "https://dl.sayframe.app/appcast.xml"
    strategy :sparkle
  end

  # Sayframe updates itself via Sparkle, so Homebrew should not reinstall on upgrade.
  auto_updates true
  # Cask symbol form means "this version or later" (macOS 14+).
  depends_on macos: :sonoma

  app "Sayframe.app"

  zap trash: [
    "~/Library/Application Support/com.sayframe.direct",
    "~/Library/Caches/com.sayframe.direct",
    "~/Library/HTTPStorages/com.sayframe.direct",
    "~/Library/Preferences/com.sayframe.direct.plist",
    "~/Library/Saved Application State/com.sayframe.direct.savedState",
  ]
end
