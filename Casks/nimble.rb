cask "nimble" do
  version "0.78.6"
  sha256 "7c9d2ecd0994e7e5c7403c39d3b4bffa3d778be8506cbe1c6444b8eae4252d10"

  url "https://github.com/kerwincarpede/nimble/releases/download/v0.78.6/Nimble_0.78.6_aarch64.dmg"
  name "Nimble"
  desc "Open project workspaces and arrange their windows from one key"
  homepage "https://kerwincarpede.github.io/nimble/"

  auto_updates true
  depends_on arch: :arm64

  app "Nimble.app"
  binary "#{appdir}/Nimble.app/Contents/MacOS/nimble"

  # Nimble is not notarized: clear the quarantine flag so it opens without
  # the Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Nimble.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.kerwincarpede.nimble",
    "~/Library/Caches/com.kerwincarpede.nimble",
    # Start at login registers a LaunchAgent named after the app.
    "~/Library/LaunchAgents/Nimble.plist",
    "~/Library/Preferences/com.kerwincarpede.nimble.plist",
    "~/Library/Saved Application State/com.kerwincarpede.nimble.savedState",
    "~/Library/WebKit/com.kerwincarpede.nimble",
  ]
end
