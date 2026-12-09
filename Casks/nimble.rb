cask "nimble" do
  version "0.52.1"
  sha256 "740d6794e64f6a25b4e020d3dbe8f1dc2f6cbb000f00925e917c032a54c30969"

  url "https://github.com/kerwincarpede/nimble/releases/download/v0.52.1/Nimble_0.52.1_aarch64.dmg"
  name "Nimble"
  desc "Open project workspaces and arrange their windows from one key"
  homepage "https://kerwincarpede.github.io/nimble/"

  auto_updates true
  depends_on arch: :arm64

  app "Nimble.app"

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
