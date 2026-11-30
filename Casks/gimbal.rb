cask "gimbal" do
  version "0.11.0"
  sha256 "28e95429a08227363fa4bc041825a72bdbce61c24e02026f9cb6e2b35c6708ca"

  url "https://github.com/kerwincarpede/gimbal/releases/download/v0.11.0/Gimbal_0.11.0_aarch64.dmg"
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
