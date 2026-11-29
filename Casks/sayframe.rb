cask "sayframe" do
  version "1.0.5"
  sha256 "691995a6c79771b119e2b003adc334115698cfde77f23267f6004558a54f0567"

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
