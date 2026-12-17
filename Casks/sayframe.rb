cask "sayframe" do
  version "1.2.6"
  sha256 "75eb1e8d7c98b12155bcef9c390898e94006151a6cb1e57750f9851ac0b98916"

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
