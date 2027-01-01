# Signing mode: ad-hoc
cask "obey-voice-app" do
  version "0.9.0"
  sha256 "839826de0fd547ce3c7db33cdc173af421bff0abc36e8a84eded7a083fe23086"

  url "https://github.com/Obedience-Corp/obey-voice/releases/download/v#{version}/obey-voice-app-v#{version}-macos-arm64.zip"
  name "Obey Voice Agent"
  desc "Native desktop interface for Obey Voice"
  homepage "https://github.com/Obedience-Corp/obey-voice"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Obey Voice Agent.app"

  uninstall quit: "com.obedience.voice-agent"

  caveats <<~EOS
    This app is ad-hoc signed and is not notarized by Apple.
    After attempting to open it, macOS may require approval in
    System Settings > Privacy & Security > Open Anyway.
    Choose providers and download speech models during first-launch setup.
    The app includes its own engine and native libraries; the CLI formula is separate.
    Settings, personas, sessions, and model caches are retained on uninstall.
  EOS
end
