cask "gimbal" do
  version "0.7.1"
  sha256 "bb4d945347cdd22711a9d5492e4cfadd81d7e477f49ab4cc09cc1ec1d9820056"

  url "https://github.com/kerwincarpede/gimbal/releases/download/v0.7.1/Gimbal_0.7.1_aarch64.dmg"
  name "Gimbal"
  desc "Open project workspaces and arrange their windows from one key"
  homepage "https://kerwincarpede.github.io/gimbal/"

  auto_updates true
  depends_on arch: :arm64

  app "Gimbal.app"

  # Gimbal is not notarized: clear the quarantine flag so it opens without
  # the Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Gimbal.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.kerwincarpede.gimbal",
    "~/Library/Caches/com.kerwincarpede.gimbal",
    # Start at login registers a LaunchAgent named after the app.
    "~/Library/LaunchAgents/Gimbal.plist",
    "~/Library/Preferences/com.kerwincarpede.gimbal.plist",
    "~/Library/Saved Application State/com.kerwincarpede.gimbal.savedState",
    "~/Library/WebKit/com.kerwincarpede.gimbal",
  ]
end
