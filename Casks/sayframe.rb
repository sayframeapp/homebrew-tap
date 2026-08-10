cask "sayframe" do
  version "1.0.2"
  sha256 "4e1a90e2840ece99ffa5be7de07a32af4053e604ae24f0433552c66cf29fdbf1"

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
