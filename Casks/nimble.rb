cask "nimble" do
  version "0.44.1"
  sha256 "a1d7252c34dde02aff97129fa667932f3d7fc028298ec5cdf3b69051ed0a9e29"

  url "https://github.com/kerwincarpede/nimble/releases/download/v0.44.1/Nimble_0.44.1_aarch64.dmg"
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
